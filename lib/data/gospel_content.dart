import 'package:flutter/material.dart';
import '../models/game_models.dart';

List<Phase> buildPhases() {
  return [
    _phase1GodExists(),
    _phase2Morality(),
    _phase3Judgment(),
    _phase4Salvation(),
  ];
}

// ─────────────────────────────────────────────
// PHASE 1 — Does God Exist?
// ─────────────────────────────────────────────
Phase _phase1GodExists() {
  return Phase(
    id: 0,
    title: 'The Beginning',
    subtitle: 'Does God exist?',
    icon: Icons.public,
    color: const Color(0xFF4FC3F7),
    status: PhaseStatus.available,
    nodes: [
      const ConversationNode(
        id: 'p1_start',
        message:
            "Welcome, traveller. Let's begin at the very foundation.\n\nHere's the biggest question humanity has ever asked...",
        type: NodeType.narrator,
        nextNodeId: 'p1_question',
      ),
      const ConversationNode(
        id: 'p1_question',
        message: 'Do you believe God exists?',
        type: NodeType.question,
        choices: [
          Choice(
            text: 'Yes, I believe God exists',
            nextNodeId: 'p1_yes',
            type: ChoiceType.agree,
          ),
          Choice(
            text: "I'm not sure...",
            nextNodeId: 'p1_doubt_matter',
            type: ChoiceType.doubt,
          ),
          Choice(
            text: "No, I don't think so",
            nextNodeId: 'p1_doubt_matter',
            type: ChoiceType.doubt,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p1_yes',
        message:
            "That's a great starting point! But let me ask — WHY do you believe God exists?\n\nFaith is wonderful, but let's also look at the evidence...",
        type: NodeType.narrator,
        nextNodeId: 'p1_proof_building',
      ),
      const ConversationNode(
        id: 'p1_doubt_matter',
        message:
            "That's honest. Let me ask you this — does it even matter whether God exists or not?",
        type: NodeType.question,
        choices: [
          Choice(
            text: "No, it doesn't matter to me",
            nextNodeId: 'p1_why_matters',
            type: ChoiceType.doubt,
          ),
          Choice(
            text: "Maybe... I'm curious to find out",
            nextNodeId: 'p1_proof_building',
            type: ChoiceType.curious,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p1_why_matters',
        message:
            "Think about it — if God exists, it changes EVERYTHING about how we understand life, purpose, morality, and what happens after death.\n\nIf there's even a chance, isn't it worth exploring?",
        type: NodeType.insight,
        nextNodeId: 'p1_proof_building',
        references: [
          Reference(
            title: "Does God Exist? — GotQuestions.org",
            url: "https://www.gotquestions.org/does-God-exist.html",
            type: ReferenceType.article,
          ),
          Reference(
            title: "Does God Exist? — Evidence",
            url: "https://www.youtube.com/watch?v=GVEaB2iHBO0",
            type: ReferenceType.video,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p1_proof_building',
        message:
            "Let's look at the world around us.\n\n🏗️ When you see a BUILDING, what do you immediately know?",
        type: NodeType.analogy,
        choices: [
          Choice(
            text: 'Someone built it — a builder!',
            nextNodeId: 'p1_proof_painting',
            type: ChoiceType.agree,
          ),
          Choice(
            text: 'It could have happened by chance',
            nextNodeId: 'p1_building_counter',
            type: ChoiceType.doubt,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p1_building_counter',
        message:
            "Has any building in history ever assembled itself by random chance? Every building — from a hut to a skyscraper — had a builder.\n\nDesign always points to a designer.",
        type: NodeType.proof,
        nextNodeId: 'p1_proof_painting',
        references: [
          Reference(
            title: "Teleological Argument for God",
            url: "https://www.gotquestions.org/teleological-argument.html",
            type: ReferenceType.article,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p1_proof_painting',
        message:
            "🎨 When you see a beautiful PAINTING, you know there was a painter.\n\nThe Mona Lisa didn't paint itself. Every masterpiece has a master behind it.",
        type: NodeType.analogy,
        nextNodeId: 'p1_proof_creation',
      ),
      const ConversationNode(
        id: 'p1_proof_creation',
        message:
            "Now look at CREATION itself...\n\n🌍 The Earth at the perfect distance from the sun\n🧬 DNA containing 3 billion letters of code\n👁️ The human eye — more complex than any camera\n🌌 A universe fine-tuned to unimaginable precision\n\nIf a building needs a builder, and a painting needs a painter...\n\nDoesn't CREATION need a CREATOR?",
        type: NodeType.revelation,
        isKeyMoment: true,
        choices: [
          Choice(
            text: 'That makes sense — there must be a Creator',
            nextNodeId: 'p1_creator_god',
            type: ChoiceType.agree,
          ),
          Choice(
            text: 'What about evolution and science?',
            nextNodeId: 'p1_science',
            type: ChoiceType.curious,
          ),
        ],
        references: [
          Reference(
            title: "Design in Nature — Evidence for God",
            url: "https://www.gotquestions.org/design-in-nature.html",
            type: ReferenceType.article,
          ),
          Reference(
            title: "The Fine-Tuning of the Universe",
            url: "https://www.youtube.com/watch?v=EE76nwimuT0",
            type: ReferenceType.video,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p1_science',
        message:
            "Great question! Science describes HOW things work, but it doesn't answer WHY they exist.\n\nEven the Big Bang had to begin somewhere. Something cannot come from nothing.\n\nMany great scientists — Newton, Galileo, Pasteur, Francis Collins — believed in God precisely BECAUSE of what science revealed.\n\nScience and God are not enemies. Science reveals the fingerprints of the Creator.",
        type: NodeType.proof,
        nextNodeId: 'p1_creator_god',
        references: [
          Reference(
            title: "Can Science and Faith Coexist?",
            url:
                "https://www.gotquestions.org/science-and-faith.html",
            type: ReferenceType.article,
          ),
          Reference(
            title: "Scientists Who Believed in God",
            url: "https://www.youtube.com/watch?v=QVDz2mTbMLo",
            type: ReferenceType.video,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p1_creator_god',
        message:
            "✨ INSIGHT UNLOCKED ✨\n\nCreation points to a Creator.\nThat Creator is GOD.\n\nYou've taken your first step on this journey. But there's more to discover about who this God is...",
        type: NodeType.revelation,
        isKeyMoment: true,
      ),
    ],
  );
}

// ─────────────────────────────────────────────
// PHASE 2 — God is Moral (Have you sinned?)
// ─────────────────────────────────────────────
Phase _phase2Morality() {
  return Phase(
    id: 1,
    title: 'The Moral Law',
    subtitle: 'Right and wrong — who decides?',
    icon: Icons.balance,
    color: const Color(0xFFFFB74D),
    nodes: [
      const ConversationNode(
        id: 'p2_start',
        message:
            "Now that we've established God exists, let's go deeper.\n\nLet me ask you something that might surprise you...",
        type: NodeType.narrator,
        nextNodeId: 'p2_murder_question',
      ),
      const ConversationNode(
        id: 'p2_murder_question',
        message: 'Is murder right or wrong?',
        type: NodeType.question,
        choices: [
          Choice(
            text: "It's wrong — obviously!",
            nextNodeId: 'p2_why_wrong',
            type: ChoiceType.agree,
          ),
          Choice(
            text: 'It depends on the situation',
            nextNodeId: 'p2_depends',
            type: ChoiceType.doubt,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p2_depends',
        message:
            "Interesting. But think about it — in every culture, in every civilization throughout history, murder of an innocent person has been considered wrong.\n\nWhere does this universal sense of right and wrong come from?",
        type: NodeType.insight,
        nextNodeId: 'p2_why_wrong',
      ),
      const ConversationNode(
        id: 'p2_why_wrong',
        message:
            "You said murder is wrong. But WHY is it wrong?\n\nIf there's no God, then we're just atoms and chemicals. Why would killing one arrangement of atoms be \"wrong\"?\n\nEveryone thinks they're right in their own eyes...",
        type: NodeType.question,
        choices: [
          Choice(
            text: 'Society decides what is right and wrong',
            nextNodeId: 'p2_society',
            type: ChoiceType.doubt,
          ),
          Choice(
            text: 'There must be a higher moral standard',
            nextNodeId: 'p2_moral_law',
            type: ChoiceType.agree,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p2_society',
        message:
            "But societies have disagreed! Some societies approved of slavery, human sacrifice, or genocide.\n\nWere they right just because their society approved it?\n\nIf morality is just opinion, then nobody can truly say anything is WRONG.\n\nBut deep down, you KNOW some things are absolutely wrong. That inner moral compass points to something bigger...",
        type: NodeType.proof,
        nextNodeId: 'p2_moral_law',
        references: [
          Reference(
            title: "Moral Argument for God's Existence",
            url: "https://www.gotquestions.org/moral-argument.html",
            type: ReferenceType.article,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p2_moral_law',
        message:
            "Here's the key insight:\n\nGod says murder is wrong — therefore, it IS wrong.\n\nGod didn't just create the universe. He also created the MORAL LAW — the standard of right and wrong.",
        type: NodeType.revelation,
        nextNodeId: 'p2_sin_check',
      ),
      const ConversationNode(
        id: 'p2_sin_check',
        message:
            "Now let's get personal. God's moral law includes:\n\n• Do not lie\n• Do not steal\n• Do not hate\n• Do not lust\n• Honour your parents\n• Do not covet\n\nHave you ever broken ANY of these?",
        type: NodeType.question,
        choices: [
          Choice(
            text: "Yes, I've broken some of these...",
            nextNodeId: 'p2_all_sinned',
            type: ChoiceType.agree,
          ),
          Choice(
            text: "I'm mostly a good person",
            nextNodeId: 'p2_good_person',
            type: ChoiceType.doubt,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p2_good_person',
        message:
            "Let me ask more specifically:\n\nHave you ever told a lie? Even a small one? That makes you a liar.\nHave you ever taken something that wasn't yours? That makes you a thief.\nHave you ever hated someone? The Bible says that's murder in the heart.\nHave you ever looked at someone with lust? That's adultery in the heart.\n\nBy God's standard, not society's — how do you measure up?",
        type: NodeType.proof,
        nextNodeId: 'p2_all_sinned',
        references: [
          Reference(
            title: "Are You a Good Person? — The Good Test",
            url: "https://www.gotquestions.org/am-I-good-enough.html",
            type: ReferenceType.article,
          ),
          Reference(
            title: "Are You A Good Person?",
            url: "https://www.youtube.com/watch?v=JjVLRBcxSBI",
            type: ReferenceType.video,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p2_all_sinned',
        message:
            '✨ INSIGHT UNLOCKED ✨\n\nGod is MORAL — He defines right and wrong.\n\nAnd by His standard, all of us have sinned.\n"For all have sinned and fall short of the glory of God." — Romans 3:23\n\nBut what happens when we break God\'s moral law?',
        type: NodeType.revelation,
        isKeyMoment: true,
        references: [
          Reference(
            title: "Romans 3:23 — What does it mean?",
            url: "https://www.gotquestions.org/Romans-3-23.html",
            type: ReferenceType.article,
          ),
        ],
      ),
    ],
  );
}

// ─────────────────────────────────────────────
// PHASE 3 — Judgment (What happens to sinners?)
// ─────────────────────────────────────────────
Phase _phase3Judgment() {
  return Phase(
    id: 2,
    title: 'The Verdict',
    subtitle: 'What happens when we break the law?',
    icon: Icons.gavel,
    color: const Color(0xFFEF5350),
    nodes: [
      const ConversationNode(
        id: 'p3_start',
        message:
            "We've established two things:\n1. God exists — He is the Creator\n2. God is moral — and we've all broken His law\n\nNow comes the hard question...",
        type: NodeType.narrator,
        nextNodeId: 'p3_break_law',
      ),
      const ConversationNode(
        id: 'p3_break_law',
        message: "What happens when we break God's moral law?",
        type: NodeType.question,
        choices: [
          Choice(
            text: 'Nothing — God will forgive everyone',
            nextNodeId: 'p3_just_forgive',
            type: ChoiceType.doubt,
          ),
          Choice(
            text: 'There must be consequences',
            nextNodeId: 'p3_god_is_just',
            type: ChoiceType.agree,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p3_just_forgive',
        message:
            "Think about it this way:\n\nIf a judge let every criminal go free — murderers, thieves, abusers — would you call that judge GOOD?\n\nOf course not! A good judge MUST punish crime.\n\nGod is a good judge. He is JUST.",
        type: NodeType.analogy,
        nextNodeId: 'p3_god_is_just',
      ),
      const ConversationNode(
        id: 'p3_god_is_just',
        message:
            "God is JUST — which means He cannot simply ignore sin.\n\nWe are accountable to Him.\n\nLet me show you an example you'll relate to...",
        type: NodeType.insight,
        nextNodeId: 'p3_traffic_example',
      ),
      const ConversationNode(
        id: 'p3_traffic_example',
        message:
            "🚦 Think of traffic laws:\n\n1. The government makes rules\n2. We must obey them\n3. If we break them and get caught...\n4. We are PUNISHED — we pay a fine!\n\nNow apply this to God:",
        type: NodeType.analogy,
        nextNodeId: 'p3_gods_law',
      ),
      const ConversationNode(
        id: 'p3_gods_law',
        message:
            "⚖️ God gave us moral law\n\nWe have broken it — we've lied, stolen, hated, lusted...\n\nWe are GUILTY before God.\n\nAnd the penalty must be paid.",
        type: NodeType.revelation,
        nextNodeId: 'p3_penalty',
      ),
      const ConversationNode(
        id: 'p3_penalty',
        message:
            "What is the penalty for sin?\n\nThe Bible says:\n\"The wages of sin is death\" — Romans 6:23\n\nThis doesn't just mean physical death. It means eternal separation from God — HELL.",
        type: NodeType.revelation,
        choices: [
          Choice(
            text: "That seems harsh...",
            nextNodeId: 'p3_seems_harsh',
            type: ChoiceType.doubt,
          ),
          Choice(
            text: "So is there no hope?",
            nextNodeId: 'p3_hope_teaser',
            type: ChoiceType.curious,
          ),
        ],
        references: [
          Reference(
            title: "What does Romans 6:23 mean?",
            url: "https://www.gotquestions.org/Romans-6-23.html",
            type: ReferenceType.article,
          ),
          Reference(
            title: "Is Hell Real?",
            url: "https://www.gotquestions.org/is-hell-real.html",
            type: ReferenceType.article,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p3_seems_harsh',
        message:
            "Consider this — we think sin is small because we compare ourselves to other people.\n\nBut sin is committed against an INFINITE, HOLY God. The severity of a crime depends on who it's against.\n\nPunching a stranger is bad. Punching a police officer is worse. An offense against the Creator of the universe carries an infinite penalty.\n\nBut don't lose hope — there's something amazing coming...",
        type: NodeType.proof,
        nextNodeId: 'p3_hope_teaser',
        references: [
          Reference(
            title: "Why is hell eternal?",
            url: "https://www.gotquestions.org/hell-eternal.html",
            type: ReferenceType.article,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p3_hope_teaser',
        message:
            "✨ INSIGHT UNLOCKED ✨\n\nGod is JUST — sin must be punished.\nWe are all guilty. The penalty is death.\n\nBut here's the thing — God is not only just...\nHe is also LOVING.\n\nAnd love made a way where there seemed to be none.",
        type: NodeType.revelation,
        isKeyMoment: true,
      ),
    ],
  );
}

// ─────────────────────────────────────────────
// PHASE 4 — Salvation (The Cross)
// ─────────────────────────────────────────────
Phase _phase4Salvation() {
  return Phase(
    id: 3,
    title: 'The Rescue',
    subtitle: 'How can we be saved?',
    icon: Icons.favorite,
    color: const Color(0xFF81C784),
    nodes: [
      const ConversationNode(
        id: 'p4_start',
        message:
            "We're guilty. The fine must be paid. We deserve punishment.\n\nBut this is where the story turns from hopeless to the most beautiful news you'll ever hear.\n\nHow do we get saved?",
        type: NodeType.narrator,
        nextNodeId: 'p4_how_saved',
      ),
      const ConversationNode(
        id: 'p4_how_saved',
        message: 'How do you think we can be saved from this penalty?',
        type: NodeType.question,
        choices: [
          Choice(
            text: 'By saying sorry and doing good works',
            nextNodeId: 'p4_good_works',
            type: ChoiceType.doubt,
          ),
          Choice(
            text: 'I think God must have made a way',
            nextNodeId: 'p4_gods_way',
            type: ChoiceType.agree,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p4_good_works',
        message:
            "That's what most people think. But imagine this in a courtroom:\n\nYou're guilty of a serious crime. You tell the judge:\n\"I'm sorry, and I promise to do good things from now on.\"\n\nWill the judge let you go? NO! The fine STILL has to be paid.\n\nBeing sorry is important, and good works are wonderful — but they can't erase the penalty.\n\n\"We must pay the penalty\" — and we can't afford it.",
        type: NodeType.analogy,
        nextNodeId: 'p4_cant_save',
      ),
      const ConversationNode(
        id: 'p4_cant_save',
        message:
            "On our own, we cannot save ourselves.\nSorry isn't enough. Good works aren't enough.\nThe penalty is too great.\n\nOur path alone leads to... paying the fine ourselves. Eternal separation. Hell.\n\nBut there IS another way...",
        type: NodeType.insight,
        nextNodeId: 'p4_gods_way',
      ),
      const ConversationNode(
        id: 'p4_gods_way',
        message:
            "✝️ GOD'S WAY\n\nGod saw our hopeless situation — guilty, unable to pay, destined for punishment.\n\nAnd out of incredible, unimaginable LOVE...\n\nGod Himself became a man.",
        type: NodeType.revelation,
        nextNodeId: 'p4_jesus',
      ),
      const ConversationNode(
        id: 'p4_jesus',
        message:
            "His name is JESUS CHRIST.\n\nGod became human. He lived a perfect, sinless life — the only one who ever did.\n\nAnd then... He chose to die on a cross.",
        type: NodeType.revelation,
        nextNodeId: 'p4_cross',
        references: [
          Reference(
            title: "Who is Jesus Christ?",
            url: "https://www.gotquestions.org/who-is-Jesus.html",
            type: ReferenceType.article,
          ),
          Reference(
            title: "The Life of Jesus — Full Movie",
            url: "https://www.youtube.com/watch?v=2mgUPt2KI08",
            type: ReferenceType.video,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p4_cross',
        message:
            "✝️ Jesus DIED on the Cross.\n\nHe took the punishment that WE deserved.\nHe PAID THE FINE for our sins.\n\nRemember the traffic law example?",
        type: NodeType.revelation,
        nextNodeId: 'p4_friend_example',
      ),
      const ConversationNode(
        id: 'p4_friend_example',
        message:
            "🚦 If you break traffic rules and get a fine...\nBut your FRIEND steps in and pays the fine for you...\nThe judge will let you go! The debt is paid.\n\n✝️ We broke God's commandments.\nJesus PAID THE FINE for us on the cross.\nGod, the just Judge, can now let us go — because the penalty has been paid!\n\n\"For God so loved the world that He gave His only Son, that whoever believes in Him shall not perish but have eternal life.\" — John 3:16",
        type: NodeType.analogy,
        isKeyMoment: true,
        nextNodeId: 'p4_what_to_do',
        references: [
          Reference(
            title: "John 3:16 — The Greatest Verse",
            url: "https://www.gotquestions.org/John-3-16.html",
            type: ReferenceType.article,
          ),
          Reference(
            title: "The Gospel in 4 Minutes",
            url: "https://www.youtube.com/watch?v=TCSUKIhjevo",
            type: ReferenceType.video,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p4_what_to_do',
        message:
            "So what must you do to be saved?\n\nTwo things:",
        type: NodeType.narrator,
        nextNodeId: 'p4_two_things',
      ),
      const ConversationNode(
        id: 'p4_two_things',
        message:
            "1️⃣ REPENT — Turn away from sin.\nRecognize your wrongdoing and choose to turn from it.\n\n2️⃣ ACCEPT JESUS — Believe in Him as your personal Lord and Saviour.\nTrust that His death on the cross paid for YOUR sins.\n\nThat's it. Not by works, not by religion, not by being \"good enough.\"\nBy GRACE, through FAITH.",
        type: NodeType.revelation,
        isKeyMoment: true,
        choices: [
          Choice(
            text: 'I want to accept this gift',
            nextNodeId: 'p4_accept',
            type: ChoiceType.agree,
          ),
          Choice(
            text: "I need to think about it",
            nextNodeId: 'p4_think',
            type: ChoiceType.neutral,
          ),
        ],
        references: [
          Reference(
            title: "How to be Saved",
            url:
                "https://www.gotquestions.org/how-can-I-be-saved.html",
            type: ReferenceType.article,
          ),
          Reference(
            title: "What is Repentance?",
            url: "https://www.gotquestions.org/repentance.html",
            type: ReferenceType.article,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p4_think',
        message:
            "That's okay! This is the most important decision of your life — take the time you need.\n\nBut remember: tomorrow is not guaranteed. The offer of grace is available NOW.\n\nWhen you're ready, come back to this moment.\n\nIn the meantime, explore the resources below to learn more.",
        type: NodeType.insight,
        references: [
          Reference(
            title: "Why should I accept Jesus today?",
            url:
                "https://www.gotquestions.org/accept-Jesus-today.html",
            type: ReferenceType.article,
          ),
          Reference(
            title: "What is the Gospel?",
            url: "https://www.youtube.com/watch?v=Optrm7lF16s",
            type: ReferenceType.video,
          ),
        ],
      ),
      const ConversationNode(
        id: 'p4_accept',
        message:
            "🎉 YOUR PRICE HAS BEEN PAID! 🎉\n\nJesus paid it all. Your sins are forgiven. You are made NEW.\n\n\"Therefore, if anyone is in Christ, the new creation has come: The old has gone, the new is here!\" — 2 Corinthians 5:17\n\n✝️ Now live for Him!\n\nWelcome to the family of God.",
        type: NodeType.revelation,
        isKeyMoment: true,
        references: [
          Reference(
            title: "I just accepted Jesus — now what?",
            url:
                "https://www.gotquestions.org/just-accepted-Jesus.html",
            type: ReferenceType.article,
          ),
          Reference(
            title: "Next Steps as a New Believer",
            url: "https://www.youtube.com/watch?v=lbbzExYwHv0",
            type: ReferenceType.video,
          ),
        ],
      ),
    ],
  );
}
