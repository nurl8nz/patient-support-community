"""
Community recommendations with k-nearest neighbors (kNN)

Idea: people who joined the same communities and follow the same health
topics probably need the same kind of support. So for each user we find
the most similar users and recommend the communities they joined.

How it works:
1. Every user becomes a list of numbers: 1 for each community they joined,
   and TOPIC_WEIGHT for each health topic they follow (0 otherwise).
2. NearestNeighbors from scikit-learn finds the K_NEIGHBORS most similar
   users (cosine similarity).
3. Every community the user has not joined gets a score: how strongly the
   similar users point to it (from 0 to 1).
4. Archived communities are never recommended.

evaluate_recommender.py uses the same functions to test the model.
"""
import numpy as np
from sklearn.neighbors import NearestNeighbors

K_NEIGHBORS = 10
TOPIC_WEIGHT = 2.0


def build_matrix(user_ids, memberships, interests, community_ids, topic_ids,
                 topic_weight=TOPIC_WEIGHT):
    """Returns the user-feature matrix (one row per user)."""
    row = {u: i for i, u in enumerate(user_ids)}
    col_c = {c: j for j, c in enumerate(community_ids)}
    col_t = {t: len(community_ids) + j for j, t in enumerate(topic_ids)}
    matrix = np.zeros((len(user_ids), len(community_ids) + len(topic_ids)))
    for u, c in memberships:
        if u in row and c in col_c:
            matrix[row[u], col_c[c]] = 1.0
    for u, t in interests:
        if u in row and t in col_t:
            matrix[row[u], col_t[t]] = topic_weight
    return matrix


def recommend_from_data(target_id, memberships, interests, communities, topic_ids,
                        k=K_NEIGHBORS, top_n=3, topic_weight=TOPIC_WEIGHT):
    """
    memberships : list of (user_id, community_id)
    interests   : list of (user_id, topic_id)
    communities : dict community_id -> {"name": ..., "status": ...}
    Returns a list of recommendations, best first:
        {"community_id", "score", "neighbors_joined", "k"}
    """
    user_ids = sorted({u for u, _ in memberships} | {u for u, _ in interests} | {target_id})
    community_ids = sorted(communities)
    matrix = build_matrix(user_ids, memberships, interests, community_ids, topic_ids,
                          topic_weight)

    target_row = user_ids.index(target_id)
    target_vec = matrix[target_row]
    if not target_vec.any():
        return []                                    # nothing to compare yet

    others = np.delete(matrix, target_row, axis=0)
    others = others[others.any(axis=1)]              # skip users with no data
    if len(others) == 0:
        return []

    k = min(k, len(others))
    model = NearestNeighbors(n_neighbors=k, metric="cosine", algorithm="brute")
    model.fit(others)
    distances, indices = model.kneighbors(target_vec.reshape(1, -1))
    similarity = 1.0 - distances[0]                  # cosine similarity of each neighbor
    neighbors = others[indices[0], :len(community_ids)]

    total = similarity.sum()
    if total <= 0:
        return []

    joined = set(np.flatnonzero(target_vec[:len(community_ids)]))
    results = []
    for j, community_id in enumerate(community_ids):
        if j in joined or communities[community_id]["status"] != "active":
            continue
        members = neighbors[:, j] > 0
        if not members.any():
            continue
        results.append({
            "community_id": community_id,
            "score": float(similarity[members].sum() / total),
            "neighbors_joined": int(members.sum()),
            "k": k,
        })
    results.sort(key=lambda r: (-r["score"], -r["neighbors_joined"], r["community_id"]))
    return results[:top_n]


def recommend_for_user(user_id, top_n=3):
    """Loads the data from MySQL through the app's db helper and runs the model."""
    from . import db

    memberships = [(r["user_id"], r["community_id"])
                   for r in db.query("SELECT user_id, community_id FROM membership")]
    interests = [(r["user_id"], r["topic_id"])
                 for r in db.query("SELECT user_id, topic_id FROM user_interest")]
    rows = db.query("SELECT community_id, name, status, description, topic_name "
                    "FROM v_community_overview")
    communities = {r["community_id"]: r for r in rows}
    topic_ids = [r["topic_id"] for r in db.query("SELECT topic_id FROM health_topic")]

    recs = recommend_from_data(user_id, memberships, interests, communities, topic_ids,
                               top_n=top_n)
    for r in recs:
        r.update(communities[r["community_id"]])
    return recs
