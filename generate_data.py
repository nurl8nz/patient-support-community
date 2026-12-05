"""
Patient Support Community & Health Resource Platform
Step 3: Mock data generator (separate from the Flask application)

Fills all 12 tables of the patient_support database with realistic mock data.
Run it AFTER schema.sql and programming_objects.sql.
Running it again clears the tables and generates fresh data.

Install:   pip install faker mysql-connector-python werkzeug
Run:       python generate_data.py
           (asks for the MySQL password; or set DB_PASSWORD, DB_USER, DB_HOST)

Every generated account uses the same password: Password123!
Demo accounts: demo_member and demo_moderator.
"""

import os
import random
import sys
from datetime import datetime, timedelta
from getpass import getpass

import mysql.connector
from faker import Faker
from werkzeug.security import generate_password_hash

# ---------------------------------------------------------------------
# Settings
# ---------------------------------------------------------------------
SEED = 5200
NUM_USERS = 100
NUM_MODERATORS = 8
NUM_DISCUSSIONS = 200
NUM_COMMENTS = 600
NUM_RESOURCES = 120
NUM_EXCEPTIONS = 40
DEMO_PASSWORD = "Password123!"

random.seed(SEED)
fake = Faker("en_US")
Faker.seed(SEED)

NOW = datetime.now().replace(microsecond=0)

# ---------------------------------------------------------------------
# Reference data
# ---------------------------------------------------------------------
HEALTH_TOPICS = [
    ("Diabetes", "Type 1 and type 2 diabetes, blood sugar control, and daily management."),
    ("Heart Health", "Heart disease, blood pressure, cholesterol, and recovery after cardiac events."),
    ("Mental Health", "Anxiety, depression, stress, and emotional wellbeing."),
    ("Cancer Support", "Diagnosis, treatment, survivorship, and support for families."),
    ("Asthma and Allergies", "Breathing conditions, triggers, inhalers, and allergy management."),
    ("Chronic Pain", "Long-term pain conditions such as fibromyalgia and migraine."),
    ("Autoimmune Conditions", "Lupus, rheumatoid arthritis, and other autoimmune diseases."),
    ("Sleep Disorders", "Insomnia, sleep apnea, and healthy sleep habits."),
    ("Pregnancy and Postpartum", "Pregnancy, birth, recovery, and the first months with a baby."),
    ("Digestive Health", "IBS, Crohn's disease, and other digestive conditions."),
    ("Long COVID", "Lasting symptoms after COVID-19 and the road to recovery."),
    ("Caregiving", "Support for people caring for a family member or friend."),
]

# (community name, topic name, focus phrase used in generated text, description)
COMMUNITIES = [
    ("Type 1 Diabetes Warriors", "Diabetes", "type 1 diabetes",
     "A place for people living with type 1 diabetes to share tips and encouragement."),
    ("Type 2 Diabetes Lifestyle", "Diabetes", "type 2 diabetes",
     "Food, exercise, and medication experiences for managing type 2 diabetes."),
    ("Heart Surgery Recovery", "Heart Health", "heart surgery recovery",
     "Support for patients and families before and after heart surgery."),
    ("Anxiety and Depression Support", "Mental Health", "anxiety and depression",
     "A judgment-free space to talk about anxiety, depression, and coping."),
    ("Breast Cancer Survivors", "Cancer Support", "breast cancer",
     "Survivors and patients sharing their journeys through treatment and beyond."),
    ("Asthma Parents Circle", "Asthma and Allergies", "childhood asthma",
     "Parents of children with asthma helping each other."),
    ("Migraine Relief Group", "Chronic Pain", "migraines",
     "Triggers, treatments, and everyday life with migraines."),
    ("Fibromyalgia Friends", "Chronic Pain", "fibromyalgia",
     "Living well with fibromyalgia and chronic fatigue."),
    ("Living with Lupus", "Autoimmune Conditions", "lupus",
     "Support and information for people living with lupus."),
    ("Rheumatoid Arthritis Support", "Autoimmune Conditions", "rheumatoid arthritis",
     "Managing joint pain, flares, and treatment for rheumatoid arthritis."),
    ("Insomnia Help Desk", "Sleep Disorders", "insomnia",
     "Sharing what helps with sleepless nights."),
    ("New Moms Support", "Pregnancy and Postpartum", "postpartum recovery",
     "New mothers supporting each other through the first year."),
    ("IBS and Crohn's Community", "Digestive Health", "IBS and Crohn's disease",
     "Diet, flares, and daily life with digestive conditions."),
    ("Long COVID Recovery", "Long COVID", "long COVID",
     "People recovering from lasting COVID-19 symptoms."),
    ("Caregivers Corner", "Caregiving", "caregiving",
     "Support for people caring for a loved one with a health condition."),
]
ARCHIVED_COMMUNITIES = {"Insomnia Help Desk", "Asthma Parents Circle"}

RESOURCE_CATEGORIES = [
    ("Article", "Written guides and educational articles."),
    ("Video", "Educational or personal experience videos."),
    ("Podcast", "Audio episodes and interviews."),
    ("Support Organization", "Charities, foundations, and local support groups."),
    ("Research", "Scientific studies and research summaries."),
    ("Tool or App", "Trackers, calculators, and mobile apps."),
]

TAGS = [
    "newly diagnosed", "medication", "side effects", "diet", "exercise", "sleep",
    "mental health", "family", "work", "insurance", "doctor visit", "symptoms",
    "treatment", "recovery", "tips", "question", "success story", "bad day",
    "research", "support", "travel", "stress", "pain", "fatigue", "nutrition",
    "therapy", "parenting", "caregiver", "relationships", "motivation",
]

DISCUSSION_TITLES = [
    "Just diagnosed with {focus}, where do I start?",
    "How do you manage {focus} on bad days?",
    "Tips for talking to your doctor about {focus}",
    "What helped you most in your first year with {focus}?",
    "Looking for diet advice for {focus}",
    "Exercise routines that work with {focus}",
    "Feeling alone with {focus} lately",
    "Questions about new treatment options for {focus}",
    "Small win today, wanted to share",
    "How do you explain {focus} to family and friends?",
    "Insurance and costs for {focus} care",
    "Medication side effects, share your experience",
    "Best apps or trackers for {focus}?",
    "Working full time with {focus}",
    "Travel tips when living with {focus}",
    "How do you deal with sleep problems and {focus}?",
    "Support for partners and family members",
    "Has anyone tried therapy for {focus}?",
]

DISCUSSION_OPENERS = [
    "I have been dealing with {focus} for a while now and wanted to hear from others.",
    "My doctor recently brought up {focus} and I am still trying to understand it.",
    "This community has helped me a lot, so I wanted to ask something.",
    "Things have been up and down with {focus} this month.",
    "I am new here and still learning how to live with {focus}.",
]
DISCUSSION_MIDDLES = [
    "Some days are easier than others, and I am trying to find a routine that works.",
    "I keep reading different advice online and it is hard to know what to trust.",
    "My family is supportive, but they do not always understand what it feels like.",
    "I have an appointment coming up and want to be better prepared this time.",
    "I tried a few changes to my daily habits and saw small improvements.",
    "Work has been stressful, and I think it affects how I feel.",
]
DISCUSSION_CLOSERS = [
    "What has worked for you?",
    "Any advice would really help.",
    "Thank you for reading, and I would love to hear your stories.",
    "Did anyone else go through something similar?",
    "What questions should I ask my doctor?",
]

COMMENTS = [
    "Thank you for sharing this. You are definitely not alone.",
    "I went through the same thing last year. It does get easier with time.",
    "Keeping a daily journal helped me notice patterns in my symptoms.",
    "Please talk to your doctor about this, they might adjust your plan.",
    "Sending you lots of support today.",
    "Small steps still count. Proud of you for reaching out.",
    "I found that a regular sleep schedule made a big difference for me.",
    "Have you looked into the resources pinned in this community?",
    "My care team suggested a support group and it really helped.",
    "Same here! I thought I was the only one.",
    "Drinking more water and taking short walks helped me a little.",
    "It took me months to find the right treatment, so do not give up.",
    "Writing down questions before appointments helps me remember everything.",
    "Great question. I would like to know the answer too.",
    "Congratulations, that is a real win!",
    "My family did not understand at first either. Sharing articles with them helped.",
    "Be gentle with yourself on the hard days.",
    "I use a tracking app and it makes conversations with my doctor easier.",
    "Thanks, this is really useful information.",
    "Has anyone tried this and noticed side effects?",
]
REPLIES = [
    "Thank you, that really means a lot.",
    "Good idea, I will try that this week.",
    "That is exactly how I feel too.",
    "Which app do you use?",
    "Thanks for the encouragement!",
    "I will bring this up at my next appointment.",
    "Glad it is working for you.",
    "Could you share a bit more about what helped?",
]

# (title template, category, URL template); URLs are real search pages
RESOURCE_TEMPLATES = [
    ("Beginner's guide to {focus}", "Article",
     "https://www.mayoclinic.org/search/search-results?q={q}"),
    ("{Focus}: questions to ask your doctor", "Article",
     "https://medlineplus.gov/search.html?q={q}"),
    ("Video: a day in the life with {focus}", "Video",
     "https://www.youtube.com/results?search_query={q}"),
    ("Video: exercises that are safe with {focus}", "Video",
     "https://www.youtube.com/results?search_query={q}+exercise"),
    ("Podcast episode on living with {focus}", "Podcast",
     "https://podcasts.apple.com/search?term={q}"),
    ("National support organizations for {focus}", "Support Organization",
     "https://www.google.com/search?q={q}+support+organization"),
    ("Recent research on {focus}", "Research",
     "https://pubmed.ncbi.nlm.nih.gov/?term={q}"),
    ("Clinical trials for {focus}", "Research",
     "https://clinicaltrials.gov/search?cond={q}"),
    ("Symptom tracker app for {focus}", "Tool or App",
     "https://www.google.com/search?q={q}+symptom+tracker+app"),
]
RESOURCE_DESCRIPTIONS = [
    "I found this helpful when I was first learning about {focus}.",
    "A clear and easy to read overview of {focus}.",
    "Sharing this because several people asked about it in discussions.",
    "My doctor recommended this, so I wanted to pass it on.",
    "Good information for family members who want to understand {focus}.",
]

EXCEPTION_DETAILS = {
    "spam": ["This looks like an advertisement.", "Repeated promotional links."],
    "misinformation": ["This claims a cure that is not supported by evidence.",
                       "The medical advice here could be dangerous."],
    "harassment": ["This comment is rude toward another member.",
                   "Personal attack in the replies."],
    "inappropriate": ["Off-topic content for this community.",
                      "Contains personal medical details of another person."],
    "other": ["The link in this post does not work.", None],
}


# ---------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------
def rand_date(start, end=NOW):
    """Random datetime between start and end (end is never in the future)."""
    end = min(end, NOW)
    if start >= end:
        return end
    seconds = int((end - start).total_seconds())
    return start + timedelta(seconds=random.randint(0, seconds))


def fill(template, focus):
    return template.format(focus=focus, Focus=focus[:1].upper() + focus[1:],
                           q=focus.replace(" ", "+").replace("'", ""))


def get_connection():
    password = os.environ.get("DB_PASSWORD")
    if password is None:
        password = getpass("MySQL password: ")
    return mysql.connector.connect(
        host=os.environ.get("DB_HOST", "localhost"),
        port=int(os.environ.get("DB_PORT", "3306")),
        user=os.environ.get("DB_USER", "root"),
        password=password,
        database=os.environ.get("DB_NAME", "patient_support"),
    )


TABLES_IN_DELETE_ORDER = [
    "content_exception", "discussion_tag", "comment", "resource", "discussion",
    "membership", "community", "user_interest", "tag", "resource_category",
    "health_topic", "user",
]


def clear_tables(cur):
    cur.execute("SET FOREIGN_KEY_CHECKS = 0")
    for table in TABLES_IN_DELETE_ORDER:
        cur.execute(f"TRUNCATE TABLE `{table}`")
    cur.execute("SET FOREIGN_KEY_CHECKS = 1")


# ---------------------------------------------------------------------
# Generators (each returns what later steps need)
# ---------------------------------------------------------------------
def insert_lookups(cur):
    topic_ids = {}
    for name, description in HEALTH_TOPICS:
        cur.execute("INSERT INTO health_topic (name, description) VALUES (%s, %s)",
                    (name, description))
        topic_ids[name] = cur.lastrowid

    category_ids = {}
    for name, description in RESOURCE_CATEGORIES:
        cur.execute("INSERT INTO resource_category (name, description) VALUES (%s, %s)",
                    (name, description))
        category_ids[name] = cur.lastrowid

    tag_ids = []
    for name in TAGS:
        cur.execute("INSERT INTO tag (name) VALUES (%s)", (name,))
        tag_ids.append(cur.lastrowid)

    return topic_ids, category_ids, tag_ids


def insert_users(cur):
    """Returns {user_id: registration_date} and the list of moderator ids."""
    password_hash = generate_password_hash(DEMO_PASSWORD)
    users = {}
    moderators = []

    people = [("demo_member", "demo.member@example.com", "Demo Member", "member"),
              ("demo_moderator", "demo.moderator@example.com", "Demo Moderator", "moderator")]
    while len(people) < NUM_USERS:
        username = fake.unique.user_name()[:50]
        if len(username) < 3:
            continue
        role = "moderator" if len(people) <= NUM_MODERATORS else "member"
        people.append((username, fake.unique.email(), fake.name(), role))

    for username, email, display_name, role in people:
        phone = fake.numerify("###-###-####") if random.random() < 0.7 else None
        registered = rand_date(NOW - timedelta(days=730), NOW - timedelta(days=30))
        cur.execute(
            "INSERT INTO user (username, email, phone_number, password_hash, "
            "display_name, registration_date, role) VALUES (%s, %s, %s, %s, %s, %s, %s)",
            (username, email, phone, password_hash, display_name, registered, role))
        users[cur.lastrowid] = registered
        if role == "moderator":
            moderators.append(cur.lastrowid)
    return users, moderators


def insert_user_interests(cur, users, topic_ids):
    """Returns {user_id: set of topic_ids the user follows}."""
    interests = {}
    for user_id in users:
        chosen = random.sample(list(topic_ids.values()), random.randint(1, 4))
        interests[user_id] = set(chosen)
        for topic_id in chosen:
            cur.execute("INSERT INTO user_interest (user_id, topic_id) VALUES (%s, %s)",
                        (user_id, topic_id))
    return interests


def insert_communities(cur, topic_ids):
    """All communities start active (archived ones are archived at the very end)."""
    communities = {}
    for name, topic, focus, description in COMMUNITIES:
        created = rand_date(NOW - timedelta(days=900), NOW - timedelta(days=760))
        cur.execute(
            "INSERT INTO community (name, description, creation_date, status, topic_id) "
            "VALUES (%s, %s, %s, 'active', %s)",
            (name, description, created, topic_ids[topic]))
        communities[cur.lastrowid] = {"name": name, "focus": focus, "created": created,
                                      "topic_id": topic_ids[topic]}
    return communities


def insert_memberships(cur, users, moderators, communities, interests):
    """Returns {community_id: {user_id: join_date}}.
    People mostly join communities about the topics they follow, with a few random
    extra communities. This gives the kNN recommender real patterns to learn from."""
    members = {cid: {} for cid in communities}
    community_ids = list(communities)

    def join(user_id, community_id):
        if user_id in members[community_id]:
            return
        start = max(users[user_id], communities[community_id]["created"])
        joined = rand_date(start, NOW - timedelta(days=7))
        cur.execute("INSERT INTO membership (user_id, community_id, join_date) "
                    "VALUES (%s, %s, %s)", (user_id, community_id, joined))
        members[community_id][user_id] = joined

    for user_id in users:
        matching = [c for c in community_ids if communities[c]["topic_id"] in interests[user_id]]
        others = [c for c in community_ids if c not in matching]
        for community_id in matching:
            if random.random() < 0.8:
                join(user_id, community_id)
        for community_id in random.sample(others, random.randint(0, 2)):
            if random.random() < 0.5:
                join(user_id, community_id)
        wanted = random.randint(4, 7) if user_id in moderators else 1   # everyone joins at least one
        while sum(user_id in m for m in members.values()) < wanted:
            pool = ([c for c in matching if user_id not in members[c]]
                    or [c for c in community_ids if user_id not in members[c]])
            join(user_id, random.choice(pool))

    user_ids = list(users)
    for community_id in community_ids:          # every community has 8+ members
        while len(members[community_id]) < 8:
            join(random.choice(user_ids), community_id)

    for community_id in community_ids:          # each community has a moderator member
        if not any(u in moderators for u in members[community_id]):
            join(random.choice(moderators), community_id)

    return members


def insert_discussions(cur, communities, members, tag_ids):
    """Returns {discussion_id: {...}}."""
    discussions = {}
    community_ids = list(communities)
    tag_rows = 0
    for _ in range(NUM_DISCUSSIONS):
        community_id = random.choice(community_ids)
        focus = communities[community_id]["focus"]
        author_id = random.choice(list(members[community_id]))
        created = rand_date(members[community_id][author_id], NOW - timedelta(days=2))
        title = fill(random.choice(DISCUSSION_TITLES), focus)
        content = " ".join([fill(random.choice(DISCUSSION_OPENERS), focus),
                            random.choice(DISCUSSION_MIDDLES),
                            random.choice(DISCUSSION_CLOSERS)])
        cur.execute(
            "INSERT INTO discussion (title, content, creation_date, status, user_id, community_id) "
            "VALUES (%s, %s, %s, 'open', %s, %s)",
            (title, content, created, author_id, community_id))
        discussion_id = cur.lastrowid
        discussions[discussion_id] = {"community_id": community_id, "author_id": author_id,
                                      "created": created}

        for tag_id in random.sample(tag_ids, random.randint(0, 5)):
            cur.execute("INSERT INTO discussion_tag (discussion_id, tag_id) VALUES (%s, %s)",
                        (discussion_id, tag_id))
            tag_rows += 1
    return discussions, tag_rows


def insert_comments(cur, discussions, members):
    """Comments are inserted in time order so replies always come after their parent."""
    discussion_ids = list(discussions)
    planned = {d: [] for d in discussion_ids}
    for _ in range(NUM_COMMENTS):
        discussion_id = random.choice(discussion_ids)
        community_id = discussions[discussion_id]["community_id"]
        author_id = random.choice(list(members[community_id]))
        start = max(discussions[discussion_id]["created"], members[community_id][author_id])
        planned[discussion_id].append((rand_date(start), author_id))

    comments = {}
    for discussion_id, items in planned.items():
        items.sort()
        earlier = []
        for created, author_id in items:
            parent_id = None
            if earlier and random.random() < 0.3:
                parent_id = random.choice(earlier)
                content = random.choice(REPLIES)
            else:
                content = random.choice(COMMENTS)
            cur.execute(
                "INSERT INTO comment (content, creation_date, user_id, discussion_id, "
                "parent_comment_id) VALUES (%s, %s, %s, %s, %s)",
                (content, created, author_id, discussion_id, parent_id))
            comment_id = cur.lastrowid
            earlier.append(comment_id)
            comments[comment_id] = {"author_id": author_id, "created": created}
    return comments


def insert_resources(cur, communities, members, category_ids):
    resources = {}
    community_ids = list(communities)
    for _ in range(NUM_RESOURCES):
        community_id = random.choice(community_ids)
        focus = communities[community_id]["focus"]
        author_id = random.choice(list(members[community_id]))
        title_t, category, url_t = random.choice(RESOURCE_TEMPLATES)
        created = rand_date(members[community_id][author_id], NOW - timedelta(days=1))
        status = "removed" if random.random() < 0.1 else "active"
        cur.execute(
            "INSERT INTO resource (title, url, content, creation_date, status, user_id, "
            "community_id, category_id) VALUES (%s, %s, %s, %s, %s, %s, %s, %s)",
            (fill(title_t, focus), fill(url_t, focus),
             fill(random.choice(RESOURCE_DESCRIPTIONS), focus),
             created, status, author_id, community_id, category_ids[category]))
        resources[cur.lastrowid] = {"author_id": author_id, "created": created}
    return resources


def insert_exceptions(cur, users, moderators, discussions, comments, resources):
    user_ids = list(users)
    targets = ([("discussion_id", i, v) for i, v in discussions.items()]
               + [("comment_id", i, v) for i, v in comments.items()]
               + [("resource_id", i, v) for i, v in resources.items()])
    used = set()
    count = 0
    while count < NUM_EXCEPTIONS:
        column, content_id, info = random.choice(targets)
        reporter_id = random.choice(user_ids)
        if reporter_id == info["author_id"] or (column, content_id, reporter_id) in used:
            continue
        used.add((column, content_id, reporter_id))

        reason = random.choice(list(EXCEPTION_DETAILS))
        details = random.choice(EXCEPTION_DETAILS[reason])
        reported = rand_date(info["created"])
        roll = random.random()
        if roll < 0.5:
            status, reviewer_id, resolved = "pending", None, None
        else:
            status = "resolved" if roll < 0.8 else "dismissed"
            reviewer_id = random.choice(moderators)
            resolved = rand_date(reported)

        values = {"discussion_id": None, "comment_id": None, "resource_id": None}
        values[column] = content_id
        cur.execute(
            "INSERT INTO content_exception (reason, details, report_date, status, "
            "resolution_date, reporter_id, reviewer_id, discussion_id, comment_id, resource_id) "
            "VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)",
            (reason, details, reported, status, resolved, reporter_id, reviewer_id,
             values["discussion_id"], values["comment_id"], values["resource_id"]))
        count += 1
    return count


def apply_final_statuses(cur, discussions, communities):
    """Close some discussions and archive some communities after all content exists."""
    closed = random.sample(list(discussions), k=len(discussions) * 15 // 100)
    for discussion_id in closed:
        cur.execute("UPDATE discussion SET status = 'closed' WHERE discussion_id = %s",
                    (discussion_id,))
    for community_id, info in communities.items():
        if info["name"] in ARCHIVED_COMMUNITIES:
            cur.execute("UPDATE community SET status = 'archived' WHERE community_id = %s",
                        (community_id,))
    return len(closed)


# ---------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------
def main():
    try:
        conn = get_connection()
    except mysql.connector.Error as err:
        print(f"Could not connect to MySQL: {err}")
        sys.exit(1)

    cur = conn.cursor()
    try:
        print("Clearing existing data...")
        clear_tables(cur)

        print("Generating data...")
        topic_ids, category_ids, tag_ids = insert_lookups(cur)
        users, moderators = insert_users(cur)
        interests = insert_user_interests(cur, users, topic_ids)
        communities = insert_communities(cur, topic_ids)
        members = insert_memberships(cur, users, moderators, communities, interests)
        discussions, tag_rows = insert_discussions(cur, communities, members, tag_ids)
        comments = insert_comments(cur, discussions, members)
        resources = insert_resources(cur, communities, members, category_ids)
        exceptions = insert_exceptions(cur, users, moderators, discussions, comments, resources)
        closed = apply_final_statuses(cur, discussions, communities)

        conn.commit()
    except mysql.connector.Error as err:
        conn.rollback()
        print(f"Database error, nothing was saved: {err}")
        sys.exit(1)
    finally:
        cur.close()
        conn.close()

    membership_rows = sum(len(m) for m in members.values())
    print("\nDone! Rows inserted:")
    print(f"  health_topic       {len(topic_ids)}")
    print(f"  resource_category  {len(category_ids)}")
    print(f"  tag                {len(tag_ids)}")
    print(f"  user               {len(users)}  ({len(moderators)} moderators)")
    print(f"  user_interest      {sum(len(t) for t in interests.values())}")
    print(f"  community          {len(communities)}  ({len(ARCHIVED_COMMUNITIES)} archived)")
    print(f"  membership         {membership_rows}")
    print(f"  discussion         {len(discussions)}  ({closed} closed)")
    print(f"  discussion_tag     {tag_rows}")
    print(f"  comment            {len(comments)}")
    print(f"  resource           {len(resources)}")
    print(f"  content_exception  {exceptions}")
    print(f"\nAll accounts use the password: {DEMO_PASSWORD}")
    print("Demo logins: demo_member / demo_moderator")


if __name__ == "__main__":
    main()
