"""
Evaluate and tune the kNN community recommender (bonus: model built from the data)

Leave-one-out test: for every user with at least 2 memberships in active
communities, hide one membership, ask the model for its top 3
recommendations, and check whether the hidden community is among them.
The result is averaged over several rounds, each hiding a different random
membership, so one lucky or unlucky pick does not decide the score.

The kNN model is compared with three simple baselines:
  random      : 3 random communities the user has not joined
  popularity  : the 3 largest communities the user has not joined
  topic match : communities about the topics the user follows, largest first

Run:
  python evaluate_recommender.py          evaluate the settings the app uses
  python evaluate_recommender.py --tune   also compare other k and topic weights
"""
import os
import random
import sys

import mysql.connector
from dotenv import load_dotenv

from app.recommender import K_NEIGHBORS, TOPIC_WEIGHT, recommend_from_data

TOP_N = 3
ROUNDS = 5
SEED = 5200
K_VALUES = [3, 5, 10, 15, 20]
TOPIC_WEIGHTS = [0.0, 0.25, 0.5, 1.0, 2.0]


def load_data():
    load_dotenv()
    conn = mysql.connector.connect(
        host=os.environ.get("DB_HOST", "localhost"),
        port=int(os.environ.get("DB_PORT", "3306")),
        user=os.environ.get("DB_USER", "root"),
        password=os.environ.get("DB_PASSWORD", ""),
        database=os.environ.get("DB_NAME", "patient_support"))
    cur = conn.cursor(dictionary=True)
    cur.execute("SELECT user_id, community_id FROM membership")
    memberships = [(r["user_id"], r["community_id"]) for r in cur.fetchall()]
    cur.execute("SELECT user_id, topic_id FROM user_interest")
    interests = [(r["user_id"], r["topic_id"]) for r in cur.fetchall()]
    cur.execute("SELECT community_id, name, status, topic_id FROM community")
    communities = {r["community_id"]: r for r in cur.fetchall()}
    cur.execute("SELECT topic_id FROM health_topic")
    topic_ids = [r["topic_id"] for r in cur.fetchall()]
    conn.close()
    return memberships, interests, communities, topic_ids


def make_test_cases(memberships, communities, seed):
    """One hidden active membership per user who has at least 2 memberships."""
    rng = random.Random(seed)
    by_user = {}
    for u, c in memberships:
        by_user.setdefault(u, set()).add(c)
    cases = []
    for user_id, joined in sorted(by_user.items()):
        candidates = sorted(c for c in joined if communities[c]["status"] == "active")
        if len(joined) >= 2 and candidates:
            cases.append((user_id, rng.choice(candidates), joined))
    return cases


def evaluate(memberships, interests, communities, topic_ids,
             k=K_NEIGHBORS, topic_weight=TOPIC_WEIGHT, rounds=ROUNDS, baselines=True):
    """Returns (users per round, {method: average hit rate})."""
    active = [c for c, info in communities.items() if info["status"] == "active"]
    totals = {"knn": 0.0, "random": 0.0, "popularity": 0.0, "topic": 0.0}
    follows = {}
    for u, t in interests:
        follows.setdefault(u, set()).add(t)
    n_users = 0
    for r in range(rounds):
        rng = random.Random(SEED + 1000 + r)
        cases = make_test_cases(memberships, communities, SEED + r)
        n_users = len(cases)
        hits = {"knn": 0, "random": 0, "popularity": 0, "topic": 0}
        for user_id, hidden, joined in cases:
            train = [(u, c) for u, c in memberships if not (u == user_id and c == hidden)]
            knn = [x["community_id"] for x in recommend_from_data(
                user_id, train, interests, communities, topic_ids,
                k=k, top_n=TOP_N, topic_weight=topic_weight)]
            hits["knn"] += hidden in knn

            if baselines:
                still_joined = joined - {hidden}
                unjoined = [c for c in active if c not in still_joined]
                hits["random"] += hidden in rng.sample(unjoined, min(TOP_N, len(unjoined)))
                size = {c: 0 for c in active}
                for _, c in train:
                    if c in size:
                        size[c] += 1
                ranked = sorted(unjoined, key=lambda c: (-size[c], c))
                hits["popularity"] += hidden in ranked[:TOP_N]
                on_topic = [c for c in ranked
                            if communities[c].get("topic_id") in follows.get(user_id, set())]
                hits["topic"] += hidden in on_topic[:TOP_N]
        for name in totals:
            totals[name] += hits[name] / len(cases) if cases else 0
    return n_users, {name: value / rounds for name, value in totals.items()}


def tune(data):
    print(f"\nTuning: average hit rate at top {TOP_N} over {ROUNDS} rounds\n")
    header = "  k \\ topic weight " + "".join(f"{w:>9}" for w in TOPIC_WEIGHTS)
    print(header)
    print("  " + "-" * (len(header) - 2))
    best = (None, None, -1.0)
    for k in K_VALUES:
        cells = []
        for w in TOPIC_WEIGHTS:
            _, rates = evaluate(*data, k=k, topic_weight=w, baselines=False)
            cells.append(rates["knn"])
            if rates["knn"] > best[2]:
                best = (k, w, rates["knn"])
        print(f"  k = {k:<14}" + "".join(f"{c:9.1%}" for c in cells))
    print(f"\nBest: k = {best[0]}, topic weight = {best[1]} -> {best[2]:.1%}")
    print(f"The app uses k = {K_NEIGHBORS}, topic weight = {TOPIC_WEIGHT} (see app/recommender.py).")


def main():
    try:
        data = load_data()
    except mysql.connector.Error as err:
        print(f"Could not connect to MySQL: {err}")
        sys.exit(1)

    users, rates = evaluate(*data)
    if not users:
        print("Not enough data to evaluate. Run generate_data.py first.")
        return
    print(f"Leave-one-out evaluation on {users} users, averaged over {ROUNDS} rounds "
          f"(hit rate at top {TOP_N})")
    print(f"Model settings: k = {K_NEIGHBORS}, topic weight = {TOPIC_WEIGHT}\n")
    print(f"  kNN recommender     {rates['knn']:6.1%}")
    print(f"  Popularity baseline {rates['popularity']:6.1%}")
    print(f"  Topic-match baseline {rates['topic']:5.1%}")
    print(f"  Random baseline     {rates['random']:6.1%}")
    print("\nHit rate = share of users whose hidden community appeared in the top "
          f"{TOP_N} recommendations.")

    if "--tune" in sys.argv:
        tune(data)


if __name__ == "__main__":
    main()
