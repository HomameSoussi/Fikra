-- Fikra MVP seed — ~20 idea cards across topics, in all 4 locales.
-- guess_answer convention:
--   number          -> the numeric answer as text (e.g. '8')
--   multiple_choice -> the 0-based INDEX of the correct option as text (e.g. '2')
--   reveal_only     -> null
-- Re-runnable: clears existing cards first.

delete from public.cards;

insert into public.cards (topic, teaser, reveal, guess_type, guess_options, guess_answer, source) values

-- 1. business / number
(
  'business',
  jsonb_build_object(
    'ary', 'Qa3idat Pareto: chno l nisba dyal l natija li kat ji men l aqalliya dyal l asbab?',
    'ar', 'مبدأ باريتو: ما النسبة المئوية من النتائج التي تأتي من أقلية الأسباب؟',
    'fr', 'Le principe de Pareto : quel pourcentage des résultats vient d''une minorité des causes ?',
    'en', 'The Pareto principle: what percent of results come from a minority of causes?'
  ),
  jsonb_build_object(
    'ary', '80%. Taqriban 80% dyal l natija kat ji men 20% dyal l majhoud. Rekkez 3la l 20% li kayjib akbar ta2thir.',
    'ar', '80%. حوالي 80% من النتائج تأتي من 20% من الأسباب. ركّز على الـ20% الأكثر تأثيرًا.',
    'fr', '80%. Environ 80% des résultats proviennent de 20% des causes. Concentrez-vous sur les 20% qui comptent le plus.',
    'en', '80%. Roughly 80% of results come from 20% of causes. Focus on the vital 20%.'
  ),
  'number', null, '80', 'Vilfredo Pareto'
),

-- 2. business / multiple_choice
(
  'business',
  jsonb_build_object(
    'ary', 'Ash kay3ni "MVP" f l startups?',
    'ar', 'ماذا يعني "MVP" في الشركات الناشئة؟',
    'fr', 'Que signifie « MVP » dans les startups ?',
    'en', 'What does "MVP" mean in startups?'
  ),
  jsonb_build_object(
    'ary', 'Minimum Viable Product: aql versione dyal l product li tqder tlanci bach tt3llem men l users.',
    'ar', 'Minimum Viable Product: أبسط نسخة من المنتج يمكنك إطلاقها لتتعلّم من المستخدمين.',
    'fr', 'Minimum Viable Product : la version la plus simple du produit que vous pouvez lancer pour apprendre des utilisateurs.',
    'en', 'Minimum Viable Product: the simplest version you can ship to start learning from real users.'
  ),
  'multiple_choice',
  jsonb_build_object(
    'ary', jsonb_build_array('Most Valuable Player', 'Minimum Viable Product', 'Maximum Value Plan'),
    'ar', jsonb_build_array('أفضل لاعب', 'أبسط منتج قابل للتطبيق', 'خطة القيمة القصوى'),
    'fr', jsonb_build_array('Most Valuable Player', 'Produit minimum viable', 'Plan de valeur maximale'),
    'en', jsonb_build_array('Most Valuable Player', 'Minimum Viable Product', 'Maximum Value Plan')
  ),
  '1', 'Eric Ries, The Lean Startup'
),

-- 3. business / reveal_only
(
  'business',
  jsonb_build_object(
    'ary', 'Lukan kan 3andek dakchi wa7ed bach tzid f business, ash howa?',
    'ar', 'لو كان عليك تحسين شيء واحد فقط في مشروعك، فماذا يكون؟',
    'fr', 'Si vous ne pouviez améliorer qu''une seule chose dans votre business ?',
    'en', 'If you could improve only one thing in your business, what would it be?'
  ),
  jsonb_build_object(
    'ary', 'Retention. Jbed clients jodod ghali, walakin li kayrje3 howa li kaybni business sa7i7. Khelli n-nas li 3andek raDyin qbel ma tjbed lokhrin.',
    'ar', 'الاحتفاظ بالعملاء. جذب عملاء جدد مكلف، لكن العملاء العائدين هم من يبني مشروعًا صحيًا. أسعِد من لديك قبل أن تطارد المزيد.',
    'fr', 'La rétention. Acquérir de nouveaux clients coûte cher ; ce sont ceux qui reviennent qui bâtissent un business sain. Comblez ceux que vous avez avant d''en chercher d''autres.',
    'en', 'Retention. New customers are expensive; the ones who come back build a healthy business. Delight who you have before chasing more.'
  ),
  'reveal_only', null, null, null
),

-- 4. business / number
(
  'business',
  jsonb_build_object(
    'ary', 'Qa3idat l 72: ila kan l fa2ida 6% f l 3am, ch7al men 3am bach yt9ed l flus dyalek?',
    'ar', 'قاعدة الـ72: إذا كان العائد 6% سنويًا، كم سنة يتضاعف فيها مالك؟',
    'fr', 'La règle de 72 : à 6% par an, en combien d''années votre argent double-t-il ?',
    'en', 'The rule of 72: at 6% a year, in how many years does your money double?'
  ),
  jsonb_build_object(
    'ary', '12 3am. Qsem 72 3la nisbat l fa2ida (72 ÷ 6 = 12). Hadi tari9a sari3a bach t7seb l ta2akkud l murakkab.',
    'ar', '12 سنة. اقسم 72 على نسبة العائد (72 ÷ 6 = 12). طريقة سريعة لتقدير الفائدة المركبة.',
    'fr', '12 ans. Divisez 72 par le taux (72 ÷ 6 = 12). Un raccourci pour estimer les intérêts composés.',
    'en', '12 years. Divide 72 by the rate (72 ÷ 6 = 12). A quick way to estimate compound growth.'
  ),
  'number', null, '12', 'Rule of 72'
),

-- 5. business / multiple_choice
(
  'business',
  jsonb_build_object(
    'ary', 'Ash kat9is l metric "churn"?',
    'ar', 'ماذا يقيس مؤشر "churn"؟',
    'fr', 'Que mesure le « churn » ?',
    'en', 'What does the "churn" metric measure?'
  ),
  jsonb_build_object(
    'ary', 'Nisbat l clients li kaysaybou l product f mudda mu3ayyana. Churn 3ali = mushkil f l qima li kat9addem.',
    'ar', 'نسبة العملاء الذين يتوقفون عن استخدام المنتج خلال فترة معينة. churn مرتفع = مشكلة في القيمة.',
    'fr', 'Le pourcentage de clients qui partent sur une période. Un churn élevé = un problème de valeur.',
    'en', 'The share of customers who stop using the product over a period. High churn signals a value problem.'
  ),
  'multiple_choice',
  jsonb_build_object(
    'ary', jsonb_build_array('L clients li kaymchiw', 'L arba7 f ch-har', 'L 3adad dyal l mawDifin'),
    'ar', jsonb_build_array('العملاء الذين يغادرون', 'الأرباح الشهرية', 'عدد الموظفين'),
    'fr', jsonb_build_array('Les clients qui partent', 'Le profit mensuel', 'Le nombre d''employés'),
    'en', jsonb_build_array('Customers who leave', 'Monthly profit', 'Number of employees')
  ),
  '0', null
),

-- 6. life / number
(
  'life',
  jsonb_build_object(
    'ary', 'B7at 3la dirassat, ch7al men yom taqriban bach wa7ed l 3ada tewlli automatique?',
    'ar', 'بحسب الدراسات، كم يومًا تقريبًا حتى تصبح العادة تلقائية؟',
    'fr', 'Selon les études, en combien de jours environ une habitude devient-elle automatique ?',
    'en', 'According to research, about how many days until a habit becomes automatic?'
  ),
  jsonb_build_object(
    'ary', 'Taqriban 66 yom (machi 21!). L mutawassit f wa7ed dirassa kan 66 yom. L mouhim machi l raqm, walakin tkemmel bla ma t9te3.',
    'ar', 'حوالي 66 يومًا (وليس 21!). كان المتوسط في إحدى الدراسات 66 يومًا. المهم ليس الرقم بل الاستمرار دون انقطاع.',
    'fr', 'Environ 66 jours (pas 21 !). La moyenne d''une étude était de 66 jours. L''essentiel : la constance, pas le chiffre.',
    'en', 'About 66 days (not 21!). One study''s average was 66 days. What matters is consistency, not the number.'
  ),
  'number', null, '66', 'Lally et al., 2009 (UCL)'
),

-- 7. life / multiple_choice
(
  'life',
  jsonb_build_object(
    'ary', 'Chno hia "qa3idat l daqi9tayn" bach tghaleb l taswif?',
    'ar', 'ما هي "قاعدة الدقيقتين" للتغلب على التسويف؟',
    'fr', 'Quelle est la « règle des deux minutes » contre la procrastination ?',
    'en', 'What is the "two-minute rule" for beating procrastination?'
  ),
  jsonb_build_object(
    'ary', 'Ila l khedma kat-khod a9al men daqi9tayn, dirha daba. O ila bghiti tbda 3ada kbira, sgharha 7tta twelli daqi9tayn bach tbda saheel.',
    'ar', 'إذا كانت المهمة تستغرق أقل من دقيقتين، فافعلها الآن. ولبدء عادة كبيرة، صغّرها حتى تصبح دقيقتين فقط لتسهل البداية.',
    'fr', 'Si une tâche prend moins de deux minutes, faites-la maintenant. Pour une grande habitude, réduisez-la à deux minutes pour démarrer.',
    'en', 'If a task takes under two minutes, do it now. To start a big habit, shrink it to two minutes so beginning feels easy.'
  ),
  'multiple_choice',
  jsonb_build_object(
    'ary', jsonb_build_array('Sttenna 2 dqayq qbel ma tbda', 'Dir l 7aja li khod a9al men 2 dqayq daba', 'Khdem 2 dqayq f kol sa3a'),
    'ar', jsonb_build_array('انتظر دقيقتين قبل البدء', 'افعل ما يستغرق أقل من دقيقتين الآن', 'اعمل دقيقتين كل ساعة'),
    'fr', jsonb_build_array('Attendre deux minutes avant de commencer', 'Faire ce qui prend moins de deux minutes maintenant', 'Travailler deux minutes par heure'),
    'en', jsonb_build_array('Wait two minutes before starting', 'Do what takes under two minutes now', 'Work two minutes every hour')
  ),
  '1', 'David Allen / James Clear'
),

-- 8. life / reveal_only
(
  'life',
  jsonb_build_object(
    'ary', '3lash l-nas kaybanlhom n-nhar dazet bzerba mli kbru?',
    'ar', 'لماذا يبدو أن الوقت يمر أسرع كلما كبرنا؟',
    'fr', 'Pourquoi le temps semble-t-il passer plus vite en vieillissant ?',
    'en', 'Why does time seem to pass faster as we get older?'
  ),
  jsonb_build_object(
    'ary', 'L-mokh kaykiyes l-waqt b l-jdid. Mli kbru, qall l-7ajat l-jdad, o l-iyam kaybanou kif b3DiyathOm. Jerreb tjedded: blasat jdad, n-nas jdad, t3llem jdid — l-waqt kayrje3 ytkebber.',
    'ar', 'الدماغ يقيس الزمن بالجديد. مع الكبر تقلّ التجارب الجديدة فتتشابه الأيام. جرّب التجديد: أماكن جديدة، أناس جدد، تعلّم جديد — يعود الزمن ليتمدد.',
    'fr', 'Le cerveau mesure le temps par la nouveauté. En vieillissant, les expériences nouvelles se raréfient et les jours se ressemblent. Renouvelez-vous : nouveaux lieux, gens, apprentissages — le temps se dilate à nouveau.',
    'en', 'The brain measures time by novelty. With age, new experiences thin out and days blur. Seek novelty — new places, people, learning — and time stretches back out.'
  ),
  'reveal_only', null, null, null
),

-- 9. life / multiple_choice
(
  'life',
  jsonb_build_object(
    'ary', 'F l qarar, ash kat9ol "sunk cost fallacy"?',
    'ar', 'في اتخاذ القرار، ما هي "مغالطة التكلفة الغارقة"؟',
    'fr', 'En décision, qu''est-ce que le « biais des coûts irrécupérables » ?',
    'en', 'In decisions, what is the "sunk cost fallacy"?'
  ),
  jsonb_build_object(
    'ary', 'Tkemmel f chi 7aja ghir 7it diteti fiha flus wlla waqt, walakin 3ad ma 3adech kat-naf3ek. Lli daz daz — qarrer 3la l mostaqbal machi 3la lli khssarti.',
    'ar', 'الاستمرار في شيء فقط لأنك أنفقت فيه مالًا أو وقتًا، رغم أنه لم يعد يفيدك. ما فات فات — قرّر بناءً على المستقبل لا على ما خسرت.',
    'fr', 'Continuer une chose juste parce qu''on y a déjà investi argent ou temps, même si elle ne sert plus. Décidez selon l''avenir, pas selon ce qui est perdu.',
    'en', 'Sticking with something only because you already spent money or time on it, even when it no longer serves you. Decide on the future, not on what''s already lost.'
  ),
  'multiple_choice',
  jsonb_build_object(
    'ary', jsonb_build_array('Tkemmel 7it diteti l flus', 'Tewqef bekri bzaf', 'Tbda bla plan'),
    'ar', jsonb_build_array('الاستمرار لأنك أنفقت بالفعل', 'التوقف مبكرًا جدًا', 'البدء بلا خطة'),
    'fr', jsonb_build_array('Continuer car on a déjà dépensé', 'Arrêter trop tôt', 'Commencer sans plan'),
    'en', jsonb_build_array('Continuing because you already spent', 'Quitting too early', 'Starting with no plan')
  ),
  '0', null
),

-- 10. life / number
(
  'life',
  jsonb_build_object(
    'ary', 'Ch7al men sa3a dyal n-n3as kayn7taj l-balegh kol lila b7al ma kayn9ol l-mutakhassisin?',
    'ar', 'كم ساعة نوم يحتاجها البالغ كل ليلة بحسب الخبراء؟',
    'fr', 'Combien d''heures de sommeil un adulte a-t-il besoin par nuit selon les experts ?',
    'en', 'How many hours of sleep does an adult need per night, per experts?'
  ),
  jsonb_build_object(
    'ary', '7 swaye3 3la l-aqal (7-9). N-n3as machi luxe, howa li kayssele7 l-mokh o l-jisem. Inqas mnha kaykhass l-tarkiz o l-mizaj.',
    'ar', '7 ساعات على الأقل (7-9). النوم ليس رفاهية، بل به يُصلح الدماغ والجسد. نقصه يضعف التركيز والمزاج.',
    'fr', 'Au moins 7 heures (7 à 9). Le sommeil n''est pas un luxe : il répare le cerveau et le corps. En manquer nuit à la concentration et à l''humeur.',
    'en', 'At least 7 hours (7–9). Sleep isn''t a luxury — it repairs brain and body. Too little hurts focus and mood.'
  ),
  'number', null, '7', 'CDC / NSF guidelines'
),

-- 11. values / reveal_only
(
  'values',
  jsonb_build_object(
    'ary', 'Wahed l-7ikma 3la l-3aTa: 3lach l-3aTa kaywreddek farha kter men l-akhd?',
    'ar', 'حكمة عن العطاء: لماذا يمنحنا العطاء سعادة أكبر من الأخذ؟',
    'fr', 'Une sagesse sur le don : pourquoi donner rend-il plus heureux que recevoir ?',
    'en', 'A note on giving: why can giving make us happier than receiving?'
  ),
  jsonb_build_object(
    'ary', 'Dirassat 3la l-3aTa bayynat belli l-nas li kayn3Tiw l-okhrin kayban 3lihom l-far7 kter. L-3aTa kayrbeTna b-le-nas o kay3Tina ma3na — machi ghir l-akhd li kayfre7.',
    'ar', 'أظهرت دراسات أن من ينفقون على غيرهم يشعرون بسعادة أكبر. العطاء يربطنا بالآخرين ويمنح معنى — لا الأخذ وحده.',
    'fr', 'Des études montrent que dépenser pour autrui rend plus heureux. Donner nous relie aux autres et donne du sens — pas seulement recevoir.',
    'en', 'Studies show that spending on others boosts happiness more than spending on yourself. Giving connects us and creates meaning.'
  ),
  'reveal_only', null, null, 'Dunn, Aknin & Norton, 2008 (Science)'
),

-- 12. values / multiple_choice
(
  'values',
  jsonb_build_object(
    'ary', 'Ash kat9ol qa3idat "l-mu3amala b-l-mithl" (Golden Rule)?',
    'ar', 'ماذا تقول "القاعدة الذهبية" في الأخلاق؟',
    'fr', 'Que dit la « règle d''or » de l''éthique ?',
    'en', 'What does the ethical "Golden Rule" say?'
  ),
  jsonb_build_object(
    'ary', '3amel n-nas kif-ma tbghi howma y3amlouk. Hadi l-qa3ida l-akhlaqiya li kaynsadou 3liha taqriban kol l-thaqafat o l-falsafat.',
    'ar', 'عامل الناس كما تحب أن يعاملوك. قاعدة أخلاقية تشترك فيها معظم الثقافات والفلسفات.',
    'fr', 'Traitez les autres comme vous aimeriez être traité. Une règle partagée par presque toutes les cultures.',
    'en', 'Treat others as you''d like to be treated. A principle shared by almost every culture and philosophy.'
  ),
  'multiple_choice',
  jsonb_build_object(
    'ary', jsonb_build_array('Khod qbel ma t3Ti', '3amel n-nas kif tbghi y3amlouk', 'Rbe7 f kol mu3amala'),
    'ar', jsonb_build_array('خذ قبل أن تعطي', 'عامل الناس كما تحب أن يعاملوك', 'اربح في كل تعامل'),
    'fr', jsonb_build_array('Prendre avant de donner', 'Traiter autrui comme on veut l''être', 'Gagner à chaque échange'),
    'en', jsonb_build_array('Take before you give', 'Treat others as you want to be treated', 'Win every exchange')
  ),
  '1', null
),

-- 13. values / reveal_only
(
  'values',
  jsonb_build_object(
    'ary', 'Chno l-far9 bin l-mas2uliya o l-loum?',
    'ar', 'ما الفرق بين تحمّل المسؤولية ولوم النفس؟',
    'fr', 'Quelle différence entre responsabilité et culpabilité ?',
    'en', 'What''s the difference between taking responsibility and blaming yourself?'
  ),
  jsonb_build_object(
    'ary', 'L-mas2uliya kat9ol "ana n-bddel hadchi" — kat3Tik l-quwwa. L-loum kay9ol "ana khayb" — kayweqqfek. Khod l-mas2uliya, khelli l-loum.',
    'ar', 'المسؤولية تقول "أنا أصلح هذا" فتمنحك القوة. اللوم يقول "أنا سيّئ" فيشلّك. خذ المسؤولية واترك جلد الذات.',
    'fr', 'La responsabilité dit « je peux corriger cela » et donne du pouvoir. La culpabilité dit « je suis mauvais » et paralyse. Prenez la première, lâchez la seconde.',
    'en', 'Responsibility says "I can fix this" and empowers you. Blame says "I am bad" and paralyzes you. Take responsibility, drop the self-blame.'
  ),
  'reveal_only', null, null, null
),

-- 14. values / multiple_choice
(
  'values',
  jsonb_build_object(
    'ary', 'F l-akhlaq, ash kat3ni "l-amana"?',
    'ar', 'في الأخلاق، ماذا تعني "الأمانة"؟',
    'fr', 'En éthique, que signifie « l''intégrité » (amana) ?',
    'en', 'In ethics, what does "integrity" (amana) mean?'
  ),
  jsonb_build_object(
    'ary', 'Tkoun nfs l-bnadem fin-ma kunti, 7tta mli 7ta-7ed ma kaychouf. L-amana hia l-tawafuq bin lli kat9ol o lli kadir.',
    'ar', 'أن تكون الشخص نفسه أينما كنت، حتى حين لا يراك أحد. الأمانة هي التطابق بين ما تقول وما تفعل.',
    'fr', 'Être la même personne partout, même quand personne ne regarde. L''intégrité, c''est l''accord entre vos paroles et vos actes.',
    'en', 'Being the same person everywhere, even when no one is watching. Integrity is the match between your words and your deeds.'
  ),
  'multiple_choice',
  jsonb_build_object(
    'ary', jsonb_build_array('Tkoun nfs l-bnadem 7tta mli 7ed ma kaychouf', 'Tjma3 l-flus', 'Tkoun da2iman l-awwel'),
    'ar', jsonb_build_array('أن تكون نفسك حتى دون رقيب', 'أن تجمع المال', 'أن تكون الأول دائمًا'),
    'fr', jsonb_build_array('Rester soi-même sans témoin', 'Accumuler de l''argent', 'Être toujours premier'),
    'en', jsonb_build_array('Being yourself with no one watching', 'Accumulating money', 'Always being first')
  ),
  '0', null
),

-- 15. science / number
(
  'science',
  jsonb_build_object(
    'ary', 'Ch7al men daqi9a kat-khod D-Dwe bach ywSel men ch-chams l l-arD?',
    'ar', 'كم دقيقة يستغرق الضوء للوصول من الشمس إلى الأرض؟',
    'fr', 'Combien de minutes la lumière met-elle pour aller du Soleil à la Terre ?',
    'en', 'How many minutes does light take to travel from the Sun to Earth?'
  ),
  jsonb_build_object(
    'ary', 'Taqriban 8 daqayq. Ya3ni mli kat-chouf ch-chams, kat-chouf-ha kif kanet 9bel b 8 daqayq — D-Dwe kayssafer b sur3a walakin l-masafa kbira bzaf.',
    'ar', 'حوالي 8 دقائق. حين ترى الشمس، تراها كما كانت قبل 8 دقائق — الضوء سريع لكن المسافة هائلة.',
    'fr', 'Environ 8 minutes. Quand vous voyez le Soleil, vous le voyez tel qu''il était il y a 8 minutes — la lumière est rapide, mais la distance est immense.',
    'en', 'About 8 minutes. When you see the Sun, you see it as it was 8 minutes ago — light is fast, but the distance is vast.'
  ),
  'number', null, '8', 'NASA'
),

-- 16. science / multiple_choice
(
  'science',
  jsonb_build_object(
    'ary', 'Ash huwa l-3uDw l-akbar f jisem l-bnadem?',
    'ar', 'ما هو أكبر عضو في جسم الإنسان؟',
    'fr', 'Quel est le plus grand organe du corps humain ?',
    'en', 'What is the largest organ in the human body?'
  ),
  jsonb_build_object(
    'ary', 'L-jeld. Howa 3uDw bi7aqq, o howa l-akbar — kay7mi l-jisem, kayneDDem l-7arara, o fih ملايين dyal l-mustaqbilat l-7issiya.',
    'ar', 'الجلد. عضو حقيقي وهو الأكبر — يحمي الجسم، ينظّم الحرارة، وفيه ملايين المستقبلات الحسّية.',
    'fr', 'La peau. C''est un véritable organe, et le plus grand — elle protège, régule la température et contient des millions de récepteurs.',
    'en', 'The skin. It''s a real organ — the largest — protecting the body, regulating temperature, and packed with sensory receptors.'
  ),
  'multiple_choice',
  jsonb_build_object(
    'ary', jsonb_build_array('L-9elb', 'L-jeld', 'L-kebda'),
    'ar', jsonb_build_array('القلب', 'الجلد', 'الكبد'),
    'fr', jsonb_build_array('Le cœur', 'La peau', 'Le foie'),
    'en', jsonb_build_array('The heart', 'The skin', 'The liver')
  ),
  '1', null
),

-- 17. science / number
(
  'science',
  jsonb_build_object(
    'ary', 'Ch7al men l-mi2a (%) dyal l-jisem dyalna huwa l-ma?',
    'ar', 'كم نسبة الماء في جسم الإنسان تقريبًا؟',
    'fr', 'Quel pourcentage du corps humain est composé d''eau ?',
    'en', 'About what percent of the human body is water?'
  ),
  jsonb_build_object(
    'ary', 'Taqriban 60%. L-ma kayn f kol khaliya, kay3awen f l-haDm, n-naql, o tanDim l-7arara. 3lach khass-na nchorbou b-zzaf.',
    'ar', 'حوالي 60%. الماء في كل خلية، ويساعد في الهضم والنقل وتنظيم الحرارة. لذلك يجب شربه بكثرة.',
    'fr', 'Environ 60%. L''eau est dans chaque cellule et aide à la digestion, au transport et à la régulation thermique. D''où l''importance de bien s''hydrater.',
    'en', 'About 60%. Water is in every cell, aiding digestion, transport, and temperature control. That''s why staying hydrated matters.'
  ),
  'number', null, '60', 'USGS'
),

-- 18. science / reveal_only
(
  'science',
  jsonb_build_object(
    'ary', '3lach s-sma kat-ban zer9a f n-nhar?',
    'ar', 'لماذا تبدو السماء زرقاء في النهار؟',
    'fr', 'Pourquoi le ciel paraît-il bleu le jour ?',
    'en', 'Why does the sky look blue during the day?'
  ),
  jsonb_build_object(
    'ary', 'D-Dwe dyal ch-chams fih kol l-alwan. Mli kaydkhol l-jaww, l-azra9 kayt-fer-re9 kter men l-7omr 7it l-mawja dyalou qSira — o 3la haqqach kat-chouf s-sma zer9a.',
    'ar', 'ضوء الشمس يحوي كل الألوان. حين يدخل الغلاف الجوي يتبعثر الأزرق أكثر من الأحمر لأن موجته أقصر — فترى السماء زرقاء.',
    'fr', 'La lumière solaire contient toutes les couleurs. Dans l''atmosphère, le bleu se disperse plus que le rouge car sa longueur d''onde est courte — d''où un ciel bleu.',
    'en', 'Sunlight holds every color. In the atmosphere, blue scatters more than red because its wavelength is shorter — so the sky looks blue.'
  ),
  'reveal_only', null, null, 'Rayleigh scattering'
),

-- 19. business / reveal_only
(
  'business',
  jsonb_build_object(
    'ary', 'Chno l-su2al l-wa7id li khass kol mochrou3 yjawbou 9bel ma yebda?',
    'ar', 'ما السؤال الوحيد الذي يجب أن يجيب عنه كل مشروع قبل أن يبدأ؟',
    'fr', 'Quelle est la seule question à laquelle tout projet doit répondre avant de démarrer ?',
    'en', 'What is the one question every venture should answer before it starts?'
  ),
  jsonb_build_object(
    'ary', '"Chkoun l-client o ash l-mochkil l-7a9i9i li kan7el-lou?" Ila ma 3reftich had ج-jawab b-deqqa, kol l-khedma li men-be3d ghadi tkoun 7ezzra. Bda men l-mochkil, machi men l-7all.',
    'ar', '"من العميل وما المشكلة الحقيقية التي أحلّها له؟" إن لم تعرف هذا بدقة، فكل ما يليه تخمين. ابدأ من المشكلة لا من الحل.',
    'fr', '« Qui est le client et quel vrai problème je lui résous ? » Sans réponse précise, tout le reste n''est que supposition. Partez du problème, pas de la solution.',
    'en', '"Who is the customer and what real problem am I solving for them?" Without a precise answer, everything after is a guess. Start from the problem, not the solution.'
  ),
  'reveal_only', null, null, null
),

-- 20. life / multiple_choice
(
  'life',
  jsonb_build_object(
    'ary', 'Ash kat3ni "growth mindset" (3a9liyat n-numuw)?',
    'ar', 'ماذا تعني "العقلية النامية" (growth mindset)؟',
    'fr', 'Que signifie l''« état d''esprit de croissance » (growth mindset) ?',
    'en', 'What does a "growth mindset" mean?'
  ),
  jsonb_build_object(
    'ary', 'L-i3tiqad belli l-qudrat kat-tطور b l-majhoud o t-ta3allum, machi haja thabta. L-li 3andhom had l-3a9liya kaychoufou l-fachal b7al furSa bach yt3llmou.',
    'ar', 'الاعتقاد بأن القدرات تنمو بالجهد والتعلّم، لا أنها ثابتة. أصحابها يرون الفشل فرصة للتعلّم.',
    'fr', 'La conviction que les capacités se développent par l''effort et l''apprentissage, plutôt que d''être figées. On y voit l''échec comme une occasion d''apprendre.',
    'en', 'The belief that abilities grow through effort and learning, rather than being fixed. People with it treat failure as a chance to learn.'
  ),
  'multiple_choice',
  jsonb_build_object(
    'ary', jsonb_build_array('L-qudrat thabta ma kat-tbeddelch', 'L-qudrat kat-tطور b l-majhoud', 'Ghir l-mawhuba kayn-jee7ou'),
    'ar', jsonb_build_array('القدرات ثابتة لا تتغير', 'القدرات تنمو بالجهد', 'الموهوبون فقط ينجحون'),
    'fr', jsonb_build_array('Les capacités sont figées', 'Les capacités grandissent par l''effort', 'Seuls les doués réussissent'),
    'en', jsonb_build_array('Abilities are fixed', 'Abilities grow with effort', 'Only the talented succeed')
  ),
  '1', 'Carol Dweck'
);
