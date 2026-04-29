/*
 Navicat Premium Data Transfer

 Source Server         : BS
 Source Server Type    : MySQL
 Source Server Version : 80033 (8.0.33)
 Source Host           : localhost:3306
 Source Schema         : project_db

 Target Server Type    : MySQL
 Target Server Version : 80033 (8.0.33)
 File Encoding         : 65001

 Date: 27/03/2026 19:44:18
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for access_token
-- ----------------------------
DROP TABLE IF EXISTS `access_token`;
CREATE TABLE `access_token`  (
  `token_id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '临时访问牌ID',
  `token` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '临时访问牌',
  `info` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '信息',
  `maxage` int NOT NULL DEFAULT 2 COMMENT '最大寿命：默认2小时',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户编号',
  PRIMARY KEY (`token_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 32 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '登陆访问时长' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of access_token
-- ----------------------------
INSERT INTO `access_token` VALUES (2, 'b3ad18b3ca9e47868f67e8fcbb94d545', NULL, 2, '2026-02-24 15:27:54', '2026-02-24 15:27:54', 5);
INSERT INTO `access_token` VALUES (3, '0c40951d90a749d4a77a9837aaf8be55', NULL, 2, '2026-02-24 15:28:30', '2026-02-24 15:28:30', 5);
INSERT INTO `access_token` VALUES (4, 'cc0ac581d6564965943959d130242927', NULL, 2, '2026-02-24 15:32:29', '2026-02-24 15:32:29', 5);
INSERT INTO `access_token` VALUES (5, 'a63121db5b1641b39650e2b07a78030c', NULL, 2, '2026-02-24 15:39:10', '2026-02-24 15:39:10', 5);
INSERT INTO `access_token` VALUES (8, '87c4b8075596472ca288b9c66cd23503', NULL, 2, '2026-02-24 15:56:08', '2026-02-24 15:56:08', 2);
INSERT INTO `access_token` VALUES (9, 'a50c3e9d9c0d48528abed51027616e9a', NULL, 2, '2026-02-24 15:56:52', '2026-02-24 15:56:52', 1);
INSERT INTO `access_token` VALUES (10, '0331f7e785b24158b1e83c152cc04860', NULL, 2, '2026-03-10 23:01:10', '2026-03-10 23:01:10', 2);
INSERT INTO `access_token` VALUES (11, '16fda60227364259b945a7738d132ac3', NULL, 2, '2026-03-10 23:02:09', '2026-03-10 23:02:09', 1);
INSERT INTO `access_token` VALUES (12, 'bf5fccee27174a3e9bde24ec60d36999', NULL, 2, '2026-03-16 14:25:06', '2026-03-16 14:25:06', 1);
INSERT INTO `access_token` VALUES (28, 'e3d80b4864fe4cdfbe3f48bc7ff45390', NULL, 2, '2026-03-20 20:03:24', '2026-03-20 20:03:24', 2);
INSERT INTO `access_token` VALUES (29, '73f71fb1ab044e2bbb594f4603e83030', NULL, 2, '2026-03-20 23:39:18', '2026-03-20 23:39:18', 5);
INSERT INTO `access_token` VALUES (30, '0311060ca84046fa80d511a6fec626d6', NULL, 2, '2026-03-22 14:40:00', '2026-03-22 14:40:00', 5);
INSERT INTO `access_token` VALUES (31, '010676fec8cf49cb868584f62dfa01db', NULL, 2, '2026-03-22 14:49:13', '2026-03-22 14:49:13', 5);

-- ----------------------------
-- Table structure for article
-- ----------------------------
DROP TABLE IF EXISTS `article`;
CREATE TABLE `article`  (
  `article_id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '文章id',
  `title` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '标题',
  `type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '文章分类',
  `hits` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '点击数',
  `praise_len` int NOT NULL DEFAULT 0 COMMENT '点赞数',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `source` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '来源',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '来源地址',
  `tag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标签',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '正文',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '封面图',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '文章描述',
  PRIMARY KEY (`article_id`, `title`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文章' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of article
-- ----------------------------
INSERT INTO `article` VALUES (1, '“金彭学院”揭牌 打造学习型企业推动创新发展', '学习平台', 78, 0, '2026-02-13 14:08:39', '2026-02-13 14:08:39', NULL, NULL, NULL, '<p>江苏金彭集团发起成立的“金彭学堂”正式揭牌，金彭集团董事长鹿守光、各职能部门负责人、受聘讲师等50余人参加仪式。“金彭学堂”的成立是金彭集团着力打造学习型企业的重要平台，标志着金彭集团在推动人才培养、经营管理方面迈上新台阶。</p><p>“金彭学堂”校长由金彭集团董事长鹿守光担任，配置副校长、执行校长各1名，下设管理系、专业技能系、供应链系、营销系、教务部等5个系（部）。金彭集团培训总监、金彭学堂执行校长李强介绍，“学堂围绕‘战略驱动、人才培养、人才评价、知识管理’四大功能定位，开展管理‘训战’、专业培训、营销培训、供应链培训、新员工培训、资源平台六大培训业务，旨在为金彭培养行业领先的专业与管理人才。”</p><p>“个人因学习而成长，企业因学习而发展，民族因学习而进步，国家因学习而富强。”仪式上，金彭集团董事长、金彭学堂校长鹿守光表示，打造学习型企业是推动企业创新持续发展的重要一环，“金彭学堂是人才成长的摇篮，愿大家在此汲取智慧力量，勇攀事业高峰。”</p><p>揭牌仪式上，西安交通大学管理学博士、深圳明微管理咨询公司创始人薄连明教授获聘为首席客座教授，北京理工大学管理学院教授马宝龙等5人获聘为客座教授。薄连明现场讲授了题为《卓越领导力，企业艰难时期的核心竞争力》的讲座。</p><p>除了启动金彭学堂，金彭集团线上学习平台已先期上线，致力于打造员工的学习“掌中宝”、指尖 “加油站”。截至目前，该平台已上线1000余门优质课程，员工学习时长累计8700多小时。</p>', '/api/upload/1834858022409601025.jpg', NULL);
INSERT INTO `article` VALUES (2, '点猫科技入选深圳市人工智能教育云资源平台', '学习平台', 971, 0, '2026-02-13 14:08:39', '2026-02-13 14:08:39', NULL, NULL, NULL, '<p>来源：咸宁新闻网2024-09-13 17:21:42</p><p>分享</p><p>近日，点猫科技正式入选深圳市人工智能教育云资源平台，为全市中小学提供人工智能教学资源和平台支撑服务，全方位助力深圳市人工智能教育普及工作，推动人工智能进校园，让每一位学生和老师都能从中受益。</p><p><br></p><p>深圳市人工智能教育云资源平台由深圳市教育局在《深圳市推进中小学人工智能教育工作方案》中提出。该工作方案旨在全面落实《教育部等十八部门关于加强新时代中小学科学教育工作的意见》《基础教育课程教学改革深化行动方案》等文件精神，进一步推动深圳人工智能教育学习资源的多元化、优质化发展，一体化推进教育、科技、人才高质量发展，全面提升中小学生人工智能素养。</p><p><br></p><p>工作方案中指出，要打造中小学人工智能教育支撑平台，市级提供基础资源包与托底学习平台，并联动社会各界开发人工智能教育拓展资源包、模型库与工具集，培育优质资源多元共建的开发应用新生态，建设智慧化人工智能教育平台与装备。目前点猫科技、腾讯、科大讯飞等优秀企业均已接入该平台。</p><p><br></p><p>点猫科技积极发挥自身优势，在深圳教育云资源平台上为全市中小学提供了集教学管理与课程资源一体化的人工智能云平台，支持教学开展、编程创作、数据管理、学情分析等多种场景;同时依照《深圳市义务教育人工智能教育课程纲要》指导，按照不同教学需求和学生基础上线一大批高质量人工智能课程，为一线教师提供优质教学资源，激发学生们的学习兴趣，培养利用人工智能技术和工具解决问题的意识和能力。</p><p><br></p><p>自成立以来，点猫科技始终专注人工智能编程教育，已为全国60000余所中小学提供编程教育服务。此次入选深圳市人工智能教育托底平台，是对其教育教学质量与企业实力的再度认可。接下来，点猫科技将继续以优质教育资源和服务助力人工智能教育发展，着力培养更多顺应时代发展要求和具有人工智能创新潜质的青少年群体，为教育强国建设和深圳打造教育强市贡献自身力量。</p>', '/api/upload/1834857831921090561.jpg', NULL);
INSERT INTO `article` VALUES (3, '新时代的大学生应该如何运用网络平台进行学习 ', '学习平台', 686, 0, '2026-02-13 14:08:39', '2026-02-13 14:08:39', NULL, NULL, NULL, '<p>新时代的大学生，既是学习的主体，又是网络的主体，掌握并运用好网络平台，对于他们个人的学习和成长都具有重要的意义。我们必须认识到，新时代的大学生不仅要用好互联网，还要善于运用互联网，因为互联网已经成为大学生生活和学习中不可或缺的一部分。当代大学生是新时代的主人，他们在享受网络带来便利的同时，也需要深入思考如何才能使网络平台成为促进学习、提升自我、健康成长的重要平台。</p><p><br></p><p>一、充分利用网络学习资源，优化自己的知识结构</p><p><br></p><p>当代大学生，在学习过程中，要树立终身学习的理念，不断优化自己的知识结构，提升自身素质。网络学习资源非常丰富，在选择和使用网络资源时，要注重知识的科学性和严谨性。</p><p><br></p><p>一些所谓的“资源”往往是没有经过严格审核的信息，其中不乏大量的虚假信息、反动信息甚至是有害信息，大学生一定要注意辨别信息真伪。</p><p><br></p><p>在知识更新加快、学习任务日益繁重的情况下，我们更需要把目光投向传统媒体和网络媒体，因为这些媒体都是经过严格审核和筛选后发布的。在这些媒体上所发布的信息是经过核实和审核的，具有权威性和准确性。我们可以利用这些传统媒体所提供的资源进行学习，还可以通过网络平台向其他领域的专业人士进行学习。网络平台上有大量专业人士为我们提供优质学习资源和服务，对于我们优化自己的知识结构、提升自身素质具有重要意义。</p><p><br></p><p>二、深入分析网络学习信息，不断提高自己的专业水平</p><p><br></p><p>网络学习资源是海量的，学生在选择时不能仅凭兴趣，而要选择自己所需要的资源，充分利用网络学习资源，才能满足自己的学习需求。目前，网上学习资源比较丰富，包括课程、课件、图书、视频等，其中课程是大学生比较熟悉和感兴趣的。学习过程中，学生要对这些课程进行认真分析研究，认真学习相关专业知识和技能。只有这样，才能更好地掌握和运用网络资源进行学习。</p><p><br></p><p>网络学习资源是一把“双刃剑”，在给学生带来便利的同时也会带来一些负面影响。因此，学生在利用网络平台进行学习时要认真分析网络教学资源的优劣之处。网上的课件、视频等教学资源虽然丰富了学生的知识体系，但也存在一些问题。有的课件只注重形式而忽视了内容，有的只注重某一方面而忽略了其他方面。这些问题都需要学生认真分析、总结、研究，从而提高自己的专业水平。</p><p><br></p><p>三、积极利用网络交流平台，锻炼自己的人际交往能力</p><p><br></p><p>我们要善于利用网络交流平台，积极地参与到各种形式的社会交往活动中去，在这个过程中不断锻炼自己的人际交往能力。由于网络信息的交流具有匿名性，因此，同学之间、师生之间可以畅所欲言，进行无顾忌的交流和沟通。在这样一个氛围自由的环境中，同学们可以畅所欲言，不受任何约束。新时代的大学生必须认识到，与人交流、沟通是一种能力，是一个人素质的综合体现。</p><p><br></p><p>因此，我们应该在网络平台上与同学进行各种形式的交流、沟通。通过网络平台与同学们进行面对面的沟通交流，不仅可以锻炼自己的口头表达能力、人际交往能力，还能拓宽自己的知识面。通过与同学们在网络平台上的交流、沟通、互动，可以增进同学之间的友谊，为将来大家毕业以后更好地开展工作奠定良好的基础。当然，在交流中也要注意把握分寸、讲究礼仪、不能随心所欲。</p><p><br></p><p>四、积极利用网络开展各种活动，锻炼自己的实践能力</p><p><br></p><p>新时代的大学生要充分利用网络平台开展各种活动，锻炼自己的实践能力，在这个过程中，要不断地提升自己，使自己获得全面发展。比如，利用网络平台开展创业实践活动，通过创建个人网站、企业网站、微信公众号等形式，利用网络开展营销、宣传、策划等活动。在这个过程中，要不断提升自己的综合素质和专业技能。</p><p><br></p><p>再比如，通过网络开展社团活动和各种活动，丰富自己的课余生活和实践能力。再比如，可以通过网络组织各种志愿者活动和公益活动等。在这个过程中，要不断地提升自己的组织能力、团队协作能力和沟通表达能力。总之，新时代的大学生要充分利用网络平台进行学习、提升自我、锻炼自己，使网络成为自己成长的重要平台。</p><p><br></p><p>“互联网+”时代已经来临，我们每一位大学生都应该积极适应这个新时代，为推动我国的教育事业发展而努力奋斗！</p><p><br></p><p>五、充分利用网络资源，发挥其在学习中的积极作用</p><p><br></p><p>当今，互联网已经成为人们学习的重要资源，在这种情况下，我们要充分利用网络平台，发挥其在学习中的积极作用。首先要加强学习资源建设，根据实际需要建设和更新相关的学习资源。</p><p><br></p><p>其次要充分利用互联网，尤其是专业网站，包括一些专业性的视频网站和专业论坛等，这些网站不仅能够丰富学生的学习资源，还能让学生及时了解相关专业领域的新知识、新技术、新进展等。再次要积极组织开展网络教育活动，如网上论坛、网上调查、网上竞赛等。</p><p><br></p><p>总之，我们要充分发挥网络平台在学习中的积极作用，不断增强学生参与网络学习的主动性和积极性，让网络平台成为学生学习的重要资源和平台。</p><p><br></p><p>以上是我对新时代大学生如何运用网络平台进行学习的一些看法和建议。</p><p><br></p><p>六、善于利用网络拓展视野，不断更新自己的知识结构</p><p><br></p><p>当今的世界已经进入了信息时代，知识经济时代，终身学习成为时代潮流。新时代的大学生要善于利用网络拓展视野，不断更新自己的知识结构，开阔眼界，获取新知。网络就像一个浩瀚的知识海洋，需要我们去探索和汲取。利用网络学习，我们可以根据自己的兴趣爱好、职业理想和人生规划等来选择学习内容，有目的地浏览新闻、阅读报刊、浏览网站等，以拓宽自己的知识面。</p>', '/api/upload/1834859500889178113.jpg', NULL);
INSERT INTO `article` VALUES (4, '数字平台为职业教育、终身学习提供更多资源', '学习平台', 281, 0, '2026-02-13 14:08:39', '2026-02-13 14:08:39', NULL, NULL, NULL, '<p>教育部召开新闻发布会，教育部职业教育与成人教育司副司长李英利在会上介绍了数字化在学习型社会建设中的应用情况。</p><p><br></p><p>一是学习型社会建设图景更加清晰。研制《学习型社会建设推进工程实施方案》，印发《学习型社会建设重点任务》，部署了学习型城市建设、县域社区学习中心建设、学历继续教育教学改革、非学历教育改革创新、三教统筹协同创新等重点任务。</p><p><br></p><p>二是学习型城市网络更加健全。聚焦数字化赋能学习型城市，以加入全球学习型城市网络的10个城市为示范，以城带乡、城乡一体，着力打牢城市数字基座，2023年推动80个城市申请加入全国学习型城市网络。</p><p><br></p><p>三是终身教育学习资源更加多元。建强终身教育平台，开展“能者为师”“智慧助老”专项行动，开放共享近8万门优质微课；推出“全民阅读、书香中国”线上学习活动专区，上线超过1万本电子书。截至2023年底，终身教育平台累计上线资源100余万个，服务学习者3600万余人次。</p><p><br></p><p>四是智慧教育平台应用更加丰富。升级改造国家智慧教育公共服务平台职教版块，加强数字资源开发与供给，新增“企业资源”“工匠精神”“智慧教研室”等专栏，2023年新接入虚拟仿真、在线精品课、专业教学资源库等2.8万个，累计汇聚各类优质资源727万余条。</p><p><br></p><p>五是老年大学办学体系更加完善。2023年3月，国家老年大学挂牌成立。截至2023年底，已成立40家老年大学分部、3000个老年学习中心、5.5万个老年学习点。全国老年教育公共服务平台围绕“德学康乐为”五个类别上线课程43.6万门，总时长408.9万分钟，线上注册用户234.1万人，服务5640万人次学习。</p><p><br></p><p>六是终身学习活动周品牌效应更加彰显。2023年，紧紧围绕“让学习成为一种生活方式”这一主题，广泛开展主题阅读、数字阅读分享、线上社会大讲堂、“社长（总编）荐书”等活动，有3200余万群众参与，人数再创新高。自2005年起，我们已连续举办19届全民终身学习活动周，累计带动4亿多群众参与。</p>', '/api/upload/1834858953738027008.jpg', NULL);
INSERT INTO `article` VALUES (5, '深耕新质生产力，推动行业高质量发展', '学习平台', 411, 0, '2026-02-13 14:08:39', '2026-02-13 14:08:39', NULL, NULL, NULL, '<p>北京量子之歌科技有限公司（量子之歌），作为一家以科技创新为核心驱动力的企业，正通过其独特的“科技+服务”双轮驱动战略，不断深耕新质生产力领域，并在银发经济中展现出强大的影响力和市场潜力。</p><p>科技创新，赋能新质生产力</p><p>量子之歌自成立以来，始终致力于前沿数字化技术的研发与应用，通过组建专业的产研团队，为直播教学、智慧教学、远程互动及优化线上学习体验提供了坚实的技术支持。公司创新性推出的“CTA模型”（即“C－课程、T－工具、A－人工智能技术”三大支柱），不仅丰富了教学内容，优化了学习工具，还通过人工智能技术的深度应用，为用户带来了前所未有的个性化学习体验。</p><p>此外，量子之歌还自主研发了多项数字化产品，如在线直播课“智能磨课”系统、智能交互辅助系统以及内容安全智能审核系统等，这些产品的广泛应用，不仅提升了课程内容研发与审核的效率，还加强了用户反馈机制，形成了从需求洞察到服务创新的闭环，进一步推动了教学模式的优化和课程内容的创新。</p><p>服务升级，深耕银发经济</p><p>在科技创新的同时，量子之歌也积极响应国家发展银发经济的号召，通过全面升级其使命和愿景，即“助力生活美好久长——Live Better, Live Longer”和“成为大人们最喜爱和信赖的长期伙伴——Become a Long-term Partner Loved and Trusted by Adult Users”，展现了对中老年人多元化美好生活需求的深刻理解和不懈追求。</p><p><br></p><p>量子之歌旗下三大平台——金融素养知识学习平台“启牛学堂”、个人价值提升终身学习平台“讲真”以及中老年兴趣学习平台“千尺学堂”，全面覆盖了不同人群的学习需求，特别是为中老年人群提供了丰富多样的学习资源和服务。公司不仅在教育领域深耕细作，还逐步延伸至消费、健康等银发群体日常生活的各个方面，以满足中老年人“社交+悦己”的需求，带来更加差异化、个性化的服务体验。</p><p>展望未来，量子之歌将继续秉持“科技+服务”的双轮驱动战略，深耕新质生产力的沃土，在推动行业高质量发展的同时，致力于为更多国人提供个性化、趣味化、专业化的学习体验。特别是在银发经济领域，量子之歌将积极响应国家政策导向，持续拓展服务领域、创新服务模式和提升产品质量，为银发经济注入更多活力，努力成为推动该领域发展的中坚力量。</p>', '/api/upload/1834858696614608897.jpg', NULL);
INSERT INTO `article` VALUES (6, '以技术升级促进教育公平', '学习平台', 546, 0, '2026-02-13 14:08:39', '2026-02-13 14:08:39', NULL, NULL, NULL, '<p>在当前国家高度重视教育公平与信息化的宏观背景下，一系列旨在促进教育资源均衡配置、提升教育质量的政策措施相继出台。这些政策不仅为教育行业指明了发展方向，也为像聚趣教育这样的在线教育平台提供了广阔的发展空间。聚趣教育深刻理解国家政策的核心要义，将其视为推动自身发展、履行社会责任的重要契机。因此，公司积极调整战略方向，加大在教育科技领域的研发投入，力求通过技术创新为教育公平贡献自己的力量。</p><p><br></p><p>聚趣教育深知，教育公平不仅仅是每个人获取知识的权利，更是社会进步的基石。作为一家多语种在线语言教育公司，聚趣教育长期助力各类学员实现留学梦想。然而，由于教育资源的不均衡分布，许多地区的学生在追求留学目标时面临重重困难。为此，聚趣教育投入大量资源研发全新的AI交互型学习APP——“小聚”，旨在利用技术力量缩小地域差异，确保全球学生平等享受高水平的教育资源。</p><p><br></p><p>技术升级亮点：小聚APP的个性化学习革命</p><p><br></p><p>“小聚”APP是聚趣教育技术创新的重要成果，它采用了最前沿的AI技术，包括自然语言处理、深度学习、大数据分析等，以实现对学生学习行为的精准捕捉和分析。通过智能算法，小聚能够根据学生的知识水平、学习习惯、兴趣偏好等多维度信息，为其量身定制个性化的学习计划和教学资源。这种高度个性化的学习体验，不仅能够有效提升学生的学习效率，还能激发他们的学习兴趣和动力，帮助他们更好地掌握知识和技能。</p><p><br></p><p><br></p><p>AI智能引擎的深度应用</p><p><br></p><p>小聚APP采用先进的自然语言处理技术(NLP)，能够准确理解学生的语音和文字输入，实现流畅的人机交互。通过智能识别学生的语言习惯和表达方式，APP能够提供更加贴近学生需求的学习资源和建议。此外，小聚APP借助深度学习算法，能够对学生的学习数据进行深度挖掘和分析，发现潜在的学习规律和趋势。这些分析结果将直接应用于个性化学习路径的制定和智能推荐系统的优化。</p><p><br></p><p>个性化学习路径的精准定制</p><p><br></p><p>小聚APP通过收集学生的语言习惯、学习行为、学习偏好等多维度信息，构建出详尽的用户画像。这些画像不仅包括学生的基本信息，还涵盖了他们的学习风格、兴趣点以及潜在的学习难点。基于用户画像，小聚APP的智能推荐系统能够为学生推荐最适合他们的学习资源和课程。这些推荐不仅考虑了学生的学习水平和目标，还充分考虑了他们的兴趣和需求，确保学习过程既高效又有趣。</p><p><br></p><p>智能测评与实时反馈</p><p><br></p><p>小聚APP内置了强大的AI测评系统，能够对学生的学习成果进行实时测评和反馈。测评内容涵盖了知识点掌握情况、技能运用水平等多个方面，确保评估结果的全面性和准确性。测评结束后，小聚APP会生成详细的个性化反馈报告。这些报告不仅指出了学生的优点和不足，还提供了具体的改进建议和学习策略。学生可以根据报告中的指导调整学习方向和方法，实现自我提升。</p><p><br></p><p>携手共创教育公平新篇章</p><p><br></p><p>教育公平是一个复杂而庞大的系统工程，需要全社会的共同努力和协作。聚趣教育深知自己在这一进程中的责任和使命，但同时也认识到仅凭一己之力难以完全实现教育公平的目标。因此，聚趣教育在此诚挚地呼吁所有同行加入到这一伟大的事业中来。</p><p><br></p><p>聚趣呼吁教育机构能够打破传统的教学模式束缚，积极引入先进的教育科技手段，为学生提供更加个性化、高效的学习体验;聚趣呼吁技术企业能够发挥自身优势，不断创新和研发出更多有利于教育公平的技术产品和服务;聚趣呼吁社会各界能够关注和支持教育公平事业，共同为构建更加公平、开放、高质量的教育体系贡献力量。</p><p><br></p><p>聚趣教育将继续深耕教育科技领域，秉持“科技赋能教育、促进教育公平”的核心理念，深化科技与教育的融合创新，为全球学习者创造更加公平、优质的学习环境，不断探索和实践更多有利于教育公平和高质量发展的新模式、新路径。聚趣相信，在国家政策的引领下和全体同行的共同努力下，一定能够共同开创教育公平的新篇章，让优质教育之光照亮每一个角落，让每一位学习者都能拥有美好的未来!</p>', '/api/upload/1871759260765913088.jpg', NULL);

-- ----------------------------
-- Table structure for article_type
-- ----------------------------
DROP TABLE IF EXISTS `article_type`;
CREATE TABLE `article_type`  (
  `type_id` smallint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `display` smallint UNSIGNED NOT NULL DEFAULT 100 COMMENT '显示顺序',
  `name` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '分类名称',
  `father_id` smallint UNSIGNED NOT NULL DEFAULT 0 COMMENT '上级分类ID',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `icon` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '分类图标',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '外链地址',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`type_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文章分类' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of article_type
-- ----------------------------
INSERT INTO `article_type` VALUES (1, 100, '学习平台', 0, NULL, NULL, NULL, '2026-02-13 14:08:39', '2026-02-13 14:08:39');

-- ----------------------------
-- Table structure for auth
-- ----------------------------
DROP TABLE IF EXISTS `auth`;
CREATE TABLE `auth`  (
  `auth_id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '授权ID',
  `user_group` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户组',
  `mod_name` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '模块名',
  `table_name` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '表名',
  `page_title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '页面标题',
  `path` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '路由路径',
  `parent` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '父级菜单',
  `parent_sort` int NOT NULL DEFAULT 0 COMMENT '父级菜单排序',
  `position` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '位置',
  `mode` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '_blank' COMMENT '跳转方式',
  `add` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '是否可增加',
  `del` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '是否可删除',
  `set` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '是否可修改',
  `get` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '是否可查看',
  `field_add` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '添加字段',
  `field_set` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '修改字段',
  `field_get` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '查询字段',
  `table_nav_name` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '跨表导航名称',
  `table_nav` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '跨表导航',
  `option` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '配置',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`auth_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 213 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户权限管理' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of auth
-- ----------------------------
INSERT INTO `auth` VALUES (1, '管理员', '学生用户', 'student_users', '学生用户', '/student_users/table', '', 0, '', '_blank', 1, 1, 1, 1, 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', NULL, '0', '{\"import_db\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (2, '管理员', '学生用户', 'student_users', '用户详情', '/student_users/view', '', 0, '', '_blank', 1, 1, 1, 1, 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (3, '管理员', '教师用户', 'teacher_user', '教师用户', '/teacher_user/table', '', 0, '', '_blank', 1, 1, 1, 1, 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', NULL, '0', '{\"examine\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (4, '管理员', '教师用户', 'teacher_user', '用户详情', '/teacher_user/view', '', 0, '', '_blank', 1, 1, 1, 1, 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (5, '管理员', '课程分类', 'course_class_nameification', '课程分类', '/course_class_nameification/table', '', 0, '', '_blank', 1, 1, 1, 1, 'course_category', 'course_category', 'course_category', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (6, '管理员', '课程分类', 'course_class_nameification', '分类详情', '/course_class_nameification/view', '', 0, '', '_blank', 1, 1, 1, 1, 'course_category', 'course_category', 'course_category', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (7, '管理员', '课程信息', 'course_information', '课程信息', '/course_information/table', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{\"examine\":true,\"can_show_comment\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (8, '管理员', '课程信息', 'course_information', '信息详情', '/course_information/view', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{\"can_limits\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (9, '管理员', '课程信息', 'course_information', '课程信息', '/course_information/list', '', 0, 'top', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (10, '管理员', '课程信息', 'course_information', '信息详情', '/course_information/details', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{\"can_comment\":true,\"can_show_comment\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (11, '管理员', '选课信息', 'course_selection_information', '选课信息', '/course_selection_information/table', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', NULL, '0', '{\"examine\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (12, '管理员', '选课信息', 'course_selection_information', '信息详情', '/course_selection_information/view', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (13, '管理员', '选课信息', 'course_selection_information', '选课信息', '/course_selection_information/edit', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (14, '管理员', '授课记录', 'lecture_record', '授课记录', '/lecture_record/table', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (15, '管理员', '授课记录', 'lecture_record', '记录详情', '/lecture_record/view', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', NULL, '0', '{\"can_limits\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (16, '管理员', '学习行为', 'learning_behavior', '学习行为', '/learning_behavior/table', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', NULL, '0', '{\"figure\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (17, '管理员', '学习行为', 'learning_behavior', '行为详情', '/learning_behavior/view', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (18, '管理员', '学生评价', 'student_evaluation', '学生评价', '/student_evaluation/table', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (19, '管理员', '学生评价', 'student_evaluation', '评价详情', '/student_evaluation/view', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (20, '管理员', '教学资源', 'teaching_resources', '教学资源', '/teaching_resources/table', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (21, '管理员', '教学资源', 'teaching_resources', '资源详情', '/teaching_resources/view', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (22, '管理员', '课程作业', 'course_work', '课程作业', '/course_work/table', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', NULL, '0', '{\"figure\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (23, '管理员', '课程作业', 'course_work', '作业详情', '/course_work/view', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', NULL, '0', '{\"can_limits\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (24, '管理员', '学生作业', 'student_homework', '学生作业', '/student_homework/table', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (25, '管理员', '学生作业', 'student_homework', '作业详情', '/student_homework/view', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (26, '管理员', '科目管理', 'subject', '科目列表', '/subject/table', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (27, '管理员', '科目管理', 'subject', '科目详情', '/subject/view', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (28, '管理员', '题库管理', 'exam_question_database', '题库列表', '/exam_question_database/table', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"export_db\":true,\"import_db\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (29, '管理员', '题库管理', 'exam_question_database', '题库详情', '/exam_question_database/view', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (30, '管理员', '在线测试', 'subject_exam', '在线测试', '/subject_exam/table', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"subject_exam\":true,\"figure\":true,\"teacher\":true,\"answers\":true,\"give_score\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (31, '管理员', '在线测试', 'subject_exam', '测试详情', '/subject_exam/view', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (32, '管理员', '在线测试', 'subject_exam', '在线测试', '/subject_exam/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"answers\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (33, '管理员', '在线测试', 'subject_exam', '测试详情', '/subject_exam/details', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (34, '管理员', '错题管理', 'user_answer_wrong', '错题列表', '/user_answer_wrong/table', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (35, '管理员', '错题管理', 'user_answer_wrong', '错题详情', '/user_answer_wrong/view', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (36, '管理员', '新闻资讯', 'article', '新闻资讯', '/article/table', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"print\":true,\"export_db\":true,\"import_db\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (37, '管理员', '新闻资讯', 'article', '资讯详情', '/article/view', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"print\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (38, '管理员', '新闻资讯', 'article', '新闻资讯', '/article/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (39, '管理员', '新闻资讯', 'article', '资讯详情', '/article/details', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"can_comment\":true,\"can_show_comment\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (40, '管理员', '资讯分类', 'article_type', '资讯分类', '/article_type/table', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (41, '管理员', '资讯分类', 'article_type', '分类详情', '/article_type/view', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (42, '管理员', '系统公告', 'notice', '系统公告', '/notice/table', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (43, '管理员', '系统公告', 'notice', '公告详情', '/notice/view', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (44, '管理员', '系统公告', 'notice', '系统公告', '/notice/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (45, '管理员', '系统公告', 'notice', '公告详情', '/notice/details', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (46, '管理员', '我的收藏', 'collect', '收藏记录', '/collect/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (47, '管理员', '我的点赞', 'praise', '点赞记录', '/praise/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (48, '管理员', '评论', 'comment', '评论管理', '/comment/table', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (49, '管理员', '评论', 'comment', '评论详情', '/comment/view', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (50, '管理员', '评论', 'comment', '我的评论', '/comment/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (51, '管理员', '评论', 'comment', '评论详情', '/comment/details', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (52, '管理员', 'AI问答', 'iframe', 'AI客服', '/iframe/iframe110', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (53, '管理员', 'AI问答', 'web', 'AI客服', '/web/index110', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (54, '游客', '学生用户', 'student_users', '学生用户', '/student_users/table', '', 0, '', '_blank', 1, 0, 0, 0, 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', NULL, '0', '{\"import_db\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (55, '游客', '学生用户', 'student_users', '用户详情', '/student_users/view', '', 0, '', '_blank', 1, 0, 0, 0, 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (56, '游客', '教师用户', 'teacher_user', '教师用户', '/teacher_user/table', '', 0, '', '_blank', 1, 0, 0, 0, 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', NULL, '0', '{\"examine\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (57, '游客', '教师用户', 'teacher_user', '用户详情', '/teacher_user/view', '', 0, '', '_blank', 1, 0, 0, 0, 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (58, '游客', '课程分类', 'course_class_nameification', '课程分类', '/course_class_nameification/table', '', 0, '', '_blank', 0, 0, 0, 0, 'course_category', 'course_category', 'course_category', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (59, '游客', '课程分类', 'course_class_nameification', '分类详情', '/course_class_nameification/view', '', 0, '', '_blank', 0, 0, 0, 0, 'course_category', 'course_category', 'course_category', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (60, '游客', '课程信息', 'course_information', '课程信息', '/course_information/table', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{\"examine\":false,\"can_show_comment\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (61, '游客', '课程信息', 'course_information', '信息详情', '/course_information/view', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{\"can_limits\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (62, '游客', '课程信息', 'course_information', '课程信息', '/course_information/list', '', 0, 'top', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (63, '游客', '课程信息', 'course_information', '信息详情', '/course_information/details', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{\"can_comment\":false,\"can_show_comment\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (64, '游客', '选课信息', 'course_selection_information', '选课信息', '/course_selection_information/table', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', NULL, '0', '{\"examine\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (65, '游客', '选课信息', 'course_selection_information', '信息详情', '/course_selection_information/view', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (66, '游客', '选课信息', 'course_selection_information', '选课信息', '/course_selection_information/edit', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (67, '游客', '授课记录', 'lecture_record', '授课记录', '/lecture_record/table', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (68, '游客', '授课记录', 'lecture_record', '记录详情', '/lecture_record/view', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', NULL, '0', '{\"can_limits\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (69, '游客', '学习行为', 'learning_behavior', '学习行为', '/learning_behavior/table', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', NULL, '0', '{\"figure\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (70, '游客', '学习行为', 'learning_behavior', '行为详情', '/learning_behavior/view', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (71, '游客', '学生评价', 'student_evaluation', '学生评价', '/student_evaluation/table', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (72, '游客', '学生评价', 'student_evaluation', '评价详情', '/student_evaluation/view', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (73, '游客', '教学资源', 'teaching_resources', '教学资源', '/teaching_resources/table', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (74, '游客', '教学资源', 'teaching_resources', '资源详情', '/teaching_resources/view', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (75, '游客', '课程作业', 'course_work', '课程作业', '/course_work/table', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', NULL, '0', '{\"figure\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (76, '游客', '课程作业', 'course_work', '作业详情', '/course_work/view', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', NULL, '0', '{\"can_limits\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (77, '游客', '学生作业', 'student_homework', '学生作业', '/student_homework/table', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (78, '游客', '学生作业', 'student_homework', '作业详情', '/student_homework/view', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (79, '游客', '科目管理', 'subject', '科目列表', '/subject/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (80, '游客', '科目管理', 'subject', '科目详情', '/subject/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (81, '游客', '题库管理', 'exam_question_database', '题库列表', '/exam_question_database/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"export_db\":false,\"import_db\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (82, '游客', '题库管理', 'exam_question_database', '题库详情', '/exam_question_database/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (83, '游客', '在线测试', 'subject_exam', '在线测试', '/subject_exam/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"subject_exam\":false,\"figure\":false,\"teacher\":false,\"answers\":false,\"give_score\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (84, '游客', '在线测试', 'subject_exam', '测试详情', '/subject_exam/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (85, '游客', '在线测试', 'subject_exam', '在线测试', '/subject_exam/list', '', 0, '', '_blank', 0, 0, 0, 1, '', '', '', NULL, '0', '{\"answers\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (86, '游客', '在线测试', 'subject_exam', '测试详情', '/subject_exam/details', '', 0, '', '_blank', 0, 0, 0, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (87, '游客', '错题管理', 'user_answer_wrong', '错题列表', '/user_answer_wrong/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (88, '游客', '错题管理', 'user_answer_wrong', '错题详情', '/user_answer_wrong/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (89, '游客', '新闻资讯', 'article', '新闻资讯', '/article/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"print\":false,\"export_db\":false,\"import_db\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (90, '游客', '新闻资讯', 'article', '资讯详情', '/article/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"print\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (91, '游客', '新闻资讯', 'article', '新闻资讯', '/article/list', '', 0, '', '_blank', 0, 0, 0, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (92, '游客', '新闻资讯', 'article', '资讯详情', '/article/details', '', 0, '', '_blank', 0, 0, 0, 1, '', '', '', NULL, '0', '{\"can_comment\":false,\"can_show_comment\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (93, '游客', '资讯分类', 'article_type', '资讯分类', '/article_type/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (94, '游客', '资讯分类', 'article_type', '分类详情', '/article_type/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (95, '游客', '系统公告', 'notice', '系统公告', '/notice/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (96, '游客', '系统公告', 'notice', '公告详情', '/notice/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (97, '游客', '系统公告', 'notice', '系统公告', '/notice/list', '', 0, '', '_blank', 0, 0, 0, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (98, '游客', '系统公告', 'notice', '公告详情', '/notice/details', '', 0, '', '_blank', 0, 0, 0, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (99, '游客', '我的收藏', 'collect', '收藏记录', '/collect/list', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (100, '游客', '我的点赞', 'praise', '点赞记录', '/praise/list', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (101, '游客', '评论', 'comment', '评论管理', '/comment/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (102, '游客', '评论', 'comment', '评论详情', '/comment/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (103, '游客', '评论', 'comment', '我的评论', '/comment/list', '', 0, '', '_blank', 0, 0, 0, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (104, '游客', '评论', 'comment', '评论详情', '/comment/details', '', 0, '', '_blank', 0, 0, 0, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (105, '游客', 'AI问答', 'iframe', 'AI问答', '/iframe/iframe110', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (106, '游客', 'AI问答', 'web', 'AI问答', '/web/index110', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (107, '学生用户', '学生用户', 'student_users', '学生用户', '/student_users/table', '', 0, '', '_blank', 0, 0, 0, 0, 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', NULL, '0', '{\"import_db\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (108, '学生用户', '学生用户', 'student_users', '用户详情', '/student_users/view', '', 0, '', '_blank', 0, 0, 1, 1, 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (109, '学生用户', '教师用户', 'teacher_user', '教师用户', '/teacher_user/table', '', 0, '', '_blank', 0, 0, 0, 0, 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', NULL, '0', '{\"examine\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (110, '学生用户', '教师用户', 'teacher_user', '用户详情', '/teacher_user/view', '', 0, '', '_blank', 0, 0, 0, 0, 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (111, '学生用户', '课程分类', 'course_class_nameification', '课程分类', '/course_class_nameification/table', '', 0, '', '_blank', 0, 0, 0, 0, 'course_category', 'course_category', 'course_category', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (112, '学生用户', '课程分类', 'course_class_nameification', '分类详情', '/course_class_nameification/view', '', 0, '', '_blank', 0, 0, 0, 0, 'course_category', 'course_category', 'course_category', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (113, '学生用户', '课程信息', 'course_information', '课程信息', '/course_information/table', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{\"examine\":false,\"can_show_comment\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (114, '学生用户', '课程信息', 'course_information', '信息详情', '/course_information/view', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{\"can_limits\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (115, '学生用户', '课程信息', 'course_information', '课程信息', '/course_information/list', '', 0, 'top', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (116, '学生用户', '课程信息', 'course_information', '信息详情', '/course_information/details', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{\"can_comment\":true,\"can_show_comment\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (117, '学生用户', '选课信息', 'course_selection_information', '选课信息', '/course_selection_information/table', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', NULL, '0', '{\"examine\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (118, '学生用户', '选课信息', 'course_selection_information', '信息详情', '/course_selection_information/view', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (119, '学生用户', '选课信息', 'course_selection_information', '选课信息', '/course_selection_information/edit', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (120, '学生用户', '授课记录', 'lecture_record', '授课记录', '/lecture_record/table', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (121, '学生用户', '授课记录', 'lecture_record', '记录详情', '/lecture_record/view', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', NULL, '0', '{\"can_limits\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (122, '学生用户', '学习行为', 'learning_behavior', '学习行为', '/learning_behavior/table', '', 0, '', '_blank', 1, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', NULL, '0', '{\"figure\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (123, '学生用户', '学习行为', 'learning_behavior', '行为详情', '/learning_behavior/view', '', 0, '', '_blank', 1, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (124, '学生用户', '学生评价', 'student_evaluation', '学生评价', '/student_evaluation/table', '', 0, '', '_blank', 1, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (125, '学生用户', '学生评价', 'student_evaluation', '评价详情', '/student_evaluation/view', '', 0, '', '_blank', 1, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (126, '学生用户', '教学资源', 'teaching_resources', '教学资源', '/teaching_resources/table', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (127, '学生用户', '教学资源', 'teaching_resources', '资源详情', '/teaching_resources/view', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (128, '学生用户', '课程作业', 'course_work', '课程作业', '/course_work/table', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', NULL, '0', '{\"figure\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (129, '学生用户', '课程作业', 'course_work', '作业详情', '/course_work/view', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', NULL, '0', '{\"can_limits\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (130, '学生用户', '学生作业', 'student_homework', '学生作业', '/student_homework/table', '', 0, '', '_blank', 1, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (131, '学生用户', '学生作业', 'student_homework', '作业详情', '/student_homework/view', '', 0, '', '_blank', 1, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (132, '学生用户', '科目管理', 'subject', '科目列表', '/subject/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (133, '学生用户', '科目管理', 'subject', '科目详情', '/subject/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (134, '学生用户', '题库管理', 'exam_question_database', '题库列表', '/exam_question_database/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"export_db\":false,\"import_db\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (135, '学生用户', '题库管理', 'exam_question_database', '题库详情', '/exam_question_database/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (136, '学生用户', '在线测试', 'subject_exam', '在线测试', '/subject_exam/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"subject_exam\":false,\"figure\":true,\"teacher\":false,\"answers\":false,\"give_score\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (137, '学生用户', '在线测试', 'subject_exam', '测试详情', '/subject_exam/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (138, '学生用户', '在线测试', 'subject_exam', '在线测试', '/subject_exam/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"answers\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (139, '学生用户', '在线测试', 'subject_exam', '测试详情', '/subject_exam/details', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (140, '学生用户', '错题管理', 'user_answer_wrong', '错题列表', '/user_answer_wrong/table', '', 0, '', '_blank', 0, 0, 0, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (141, '学生用户', '错题管理', 'user_answer_wrong', '错题详情', '/user_answer_wrong/view', '', 0, '', '_blank', 0, 0, 0, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (142, '学生用户', '新闻资讯', 'article', '新闻资讯', '/article/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"print\":false,\"export_db\":false,\"import_db\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (143, '学生用户', '新闻资讯', 'article', '资讯详情', '/article/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"print\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (144, '学生用户', '新闻资讯', 'article', '新闻资讯', '/article/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (145, '学生用户', '新闻资讯', 'article', '资讯详情', '/article/details', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"can_comment\":true,\"can_show_comment\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (146, '学生用户', '资讯分类', 'article_type', '资讯分类', '/article_type/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (147, '学生用户', '资讯分类', 'article_type', '分类详情', '/article_type/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (148, '学生用户', '系统公告', 'notice', '系统公告', '/notice/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (149, '学生用户', '系统公告', 'notice', '公告详情', '/notice/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (150, '学生用户', '系统公告', 'notice', '系统公告', '/notice/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (151, '学生用户', '系统公告', 'notice', '公告详情', '/notice/details', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (152, '学生用户', '我的收藏', 'collect', '收藏记录', '/collect/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (153, '学生用户', '我的点赞', 'praise', '点赞记录', '/praise/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (154, '学生用户', '评论', 'comment', '评论管理', '/comment/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (155, '学生用户', '评论', 'comment', '评论详情', '/comment/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (156, '学生用户', '评论', 'comment', '我的评论', '/comment/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (157, '学生用户', '评论', 'comment', '评论详情', '/comment/details', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (158, '学生用户', 'AI问答', 'iframe', 'AI问答', '/iframe/iframe110', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (159, '学生用户', 'AI问答', 'web', 'AI客服', '/web/index110', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (160, '教师用户', '学生用户', 'student_users', '学生用户', '/student_users/table', '', 0, '', '_blank', 0, 0, 0, 0, 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', NULL, '0', '{\"import_db\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (161, '教师用户', '学生用户', 'student_users', '用户详情', '/student_users/view', '', 0, '', '_blank', 0, 0, 0, 0, 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', 'student_name,student_number,student_mobile_phone', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (162, '教师用户', '教师用户', 'teacher_user', '教师用户', '/teacher_user/table', '', 0, '', '_blank', 0, 0, 0, 0, 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', NULL, '0', '{\"examine\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (163, '教师用户', '教师用户', 'teacher_user', '用户详情', '/teacher_user/view', '', 0, '', '_blank', 0, 0, 1, 1, 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', 'teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (164, '教师用户', '课程分类', 'course_class_nameification', '课程分类', '/course_class_nameification/table', '', 0, '', '_blank', 0, 0, 0, 0, 'course_category', 'course_category', 'course_category', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (165, '教师用户', '课程分类', 'course_class_nameification', '分类详情', '/course_class_nameification/view', '', 0, '', '_blank', 0, 0, 0, 0, 'course_category', 'course_category', 'course_category', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (166, '教师用户', '课程信息', 'course_information', '课程信息', '/course_information/table', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{\"examine\":false,\"can_show_comment\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (167, '教师用户', '课程信息', 'course_information', '信息详情', '/course_information/view', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{\"can_limits\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (168, '教师用户', '课程信息', 'course_information', '课程信息', '/course_information/list', '', 0, 'top', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (169, '教师用户', '课程信息', 'course_information', '信息详情', '/course_information/details', '', 0, '', '_blank', 1, 1, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', 'course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss', NULL, '0', '{\"can_comment\":true,\"can_show_comment\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (170, '教师用户', '选课信息', 'course_selection_information', '选课信息', '/course_selection_information/table', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', NULL, '0', '{\"examine\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (171, '教师用户', '选课信息', 'course_selection_information', '信息详情', '/course_selection_information/view', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (172, '教师用户', '选课信息', 'course_selection_information', '选课信息', '/course_selection_information/edit', '', 0, '', '_blank', 0, 0, 0, 0, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (173, '教师用户', '授课记录', 'lecture_record', '授课记录', '/lecture_record/table', '', 0, '', '_blank', 1, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (174, '教师用户', '授课记录', 'lecture_record', '记录详情', '/lecture_record/view', '', 0, '', '_blank', 1, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents', NULL, '0', '{\"can_limits\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (175, '教师用户', '学习行为', 'learning_behavior', '学习行为', '/learning_behavior/table', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', NULL, '0', '{\"figure\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (176, '教师用户', '学习行为', 'learning_behavior', '行为详情', '/learning_behavior/view', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (177, '教师用户', '学生评价', 'student_evaluation', '学生评价', '/student_evaluation/table', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (178, '教师用户', '学生评价', 'student_evaluation', '评价详情', '/student_evaluation/view', '', 0, '', '_blank', 0, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (179, '教师用户', '教学资源', 'teaching_resources', '教学资源', '/teaching_resources/table', '', 0, '', '_blank', 1, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (180, '教师用户', '教学资源', 'teaching_resources', '资源详情', '/teaching_resources/view', '', 0, '', '_blank', 1, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (181, '教师用户', '课程作业', 'course_work', '课程作业', '/course_work/table', '', 0, '', '_blank', 1, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', NULL, '0', '{\"figure\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (182, '教师用户', '课程作业', 'course_work', '作业详情', '/course_work/view', '', 0, '', '_blank', 1, 0, 0, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate', NULL, '0', '{\"can_limits\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (183, '教师用户', '学生作业', 'student_homework', '学生作业', '/student_homework/table', '', 0, '', '_blank', 0, 0, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', 'teacher_rating,feedback_comments', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (184, '教师用户', '学生作业', 'student_homework', '作业详情', '/student_homework/view', '', 0, '', '_blank', 0, 0, 1, 1, 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', 'teacher_rating,feedback_comments', 'course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (185, '教师用户', '科目管理', 'subject', '科目列表', '/subject/table', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (186, '教师用户', '科目管理', 'subject', '科目详情', '/subject/view', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (187, '教师用户', '题库管理', 'exam_question_database', '题库列表', '/exam_question_database/table', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"export_db\":true,\"import_db\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (188, '教师用户', '题库管理', 'exam_question_database', '题库详情', '/exam_question_database/view', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (189, '教师用户', '在线测试', 'subject_exam', '在线测试', '/subject_exam/table', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"subject_exam\":true,\"figure\":true,\"teacher\":true,\"answers\":false,\"give_score\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (190, '教师用户', '在线测试', 'subject_exam', '测试详情', '/subject_exam/view', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (191, '教师用户', '在线测试', 'subject_exam', '在线测试', '/subject_exam/list', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"answers\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (192, '教师用户', '在线测试', 'subject_exam', '测试详情', '/subject_exam/details', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (193, '教师用户', '错题管理', 'user_answer_wrong', '错题列表', '/user_answer_wrong/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (194, '教师用户', '错题管理', 'user_answer_wrong', '错题详情', '/user_answer_wrong/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (195, '教师用户', '新闻资讯', 'article', '新闻资讯', '/article/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"print\":false,\"export_db\":false,\"import_db\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (196, '教师用户', '新闻资讯', 'article', '资讯详情', '/article/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{\"print\":false}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (197, '教师用户', '新闻资讯', 'article', '新闻资讯', '/article/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (198, '教师用户', '新闻资讯', 'article', '资讯详情', '/article/details', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{\"can_comment\":true,\"can_show_comment\":true}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (199, '教师用户', '资讯分类', 'article_type', '资讯分类', '/article_type/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (200, '教师用户', '资讯分类', 'article_type', '分类详情', '/article_type/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (201, '教师用户', '系统公告', 'notice', '系统公告', '/notice/table', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (202, '教师用户', '系统公告', 'notice', '公告详情', '/notice/view', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (203, '教师用户', '系统公告', 'notice', '系统公告', '/notice/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (204, '教师用户', '系统公告', 'notice', '公告详情', '/notice/details', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (205, '教师用户', '我的收藏', 'collect', '收藏记录', '/collect/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (206, '教师用户', '我的点赞', 'praise', '点赞记录', '/praise/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (207, '教师用户', '评论', 'comment', '评论管理', '/comment/table', '', 0, '', '_blank', 0, 1, 0, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (208, '教师用户', '评论', 'comment', '评论详情', '/comment/view', '', 0, '', '_blank', 0, 1, 0, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `auth` VALUES (209, '教师用户', '评论', 'comment', '我的评论', '/comment/list', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:39', '2026-02-13 14:08:39');
INSERT INTO `auth` VALUES (210, '教师用户', '评论', 'comment', '评论详情', '/comment/details', '', 0, '', '_blank', 1, 1, 1, 1, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:39', '2026-02-13 14:08:39');
INSERT INTO `auth` VALUES (211, '教师用户', 'AI问答', 'iframe', 'AI问答', '/iframe/iframe110', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:39', '2026-02-13 14:08:39');
INSERT INTO `auth` VALUES (212, '教师用户', 'AI问答', 'web', 'AI问答', '/web/index110', '', 0, '', '_blank', 0, 0, 0, 0, '', '', '', NULL, '0', '{}', '2026-02-13 14:08:39', '2026-02-13 14:08:39');

-- ----------------------------
-- Table structure for code_token
-- ----------------------------
DROP TABLE IF EXISTS `code_token`;
CREATE TABLE `code_token`  (
  `code_token_id` int NOT NULL AUTO_INCREMENT COMMENT '验证码ID',
  `token` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL COMMENT '令牌',
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL COMMENT '验证码',
  `expire_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '失效时间',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`code_token_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '验证码' ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of code_token
-- ----------------------------

-- ----------------------------
-- Table structure for collect
-- ----------------------------
DROP TABLE IF EXISTS `collect`;
CREATE TABLE `collect`  (
  `collect_id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '收藏ID',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '收藏人ID',
  `source_table` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '来源字段',
  `source_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '来源ID',
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '标题',
  `img` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '封面',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`collect_id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `collect_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '收藏' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of collect
-- ----------------------------

-- ----------------------------
-- Table structure for comment
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment`  (
  `comment_id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '评论ID',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '评论人ID',
  `reply_to_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '回复评论ID',
  `content` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '内容',
  `nickname` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '头像地址',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `source_table` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '来源字段',
  `source_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '来源ID',
  `hidden` tinyint NULL DEFAULT 0 COMMENT '是否隐藏',
  `sticky` tinyint NULL DEFAULT 0 COMMENT '是否置顶',
  PRIMARY KEY (`comment_id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `comment_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '评论' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of comment
-- ----------------------------

-- ----------------------------
-- Table structure for course_chapter
-- ----------------------------
DROP TABLE IF EXISTS `course_chapter`;
CREATE TABLE `course_chapter`  (
  `chapter_id` int NOT NULL AUTO_INCREMENT COMMENT '章节ID',
  `course_information_id` int NOT NULL COMMENT '课程ID',
  `chapter_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '章节编号',
  `chapter_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '章节名称',
  `chapter_order` int NULL DEFAULT 0 COMMENT '章节排序',
  `chapter_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '章节描述',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` int NULL DEFAULT 1 COMMENT '创建用户ID',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`chapter_id`) USING BTREE,
  INDEX `course_id`(`course_information_id` ASC) USING BTREE,
  CONSTRAINT `course_chapter_ibfk_1` FOREIGN KEY (`course_information_id`) REFERENCES `course_information` (`course_information_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '课程章节' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of course_chapter
-- ----------------------------
INSERT INTO `course_chapter` VALUES (1, 1, 'CH01', '第一章 基础概念', 1, '介绍课程基础知识', '2026-03-20 20:37:56', 1, '2026-03-20 20:37:56');
INSERT INTO `course_chapter` VALUES (2, 1, 'CH02', '第二章 进阶应用', 2, '深入学习应用技巧', '2026-03-20 20:37:56', 1, '2026-03-20 20:37:56');
INSERT INTO `course_chapter` VALUES (3, 1, 'CH03', '第三章 实战项目', 3, '项目实战演练', '2026-03-20 20:37:56', 1, '2026-03-20 20:37:56');
INSERT INTO `course_chapter` VALUES (4, 2, 'CH01', '第一章 入门指南', 1, '快速入门', '2026-03-20 20:37:56', 1, '2026-03-20 20:37:56');
INSERT INTO `course_chapter` VALUES (5, 2, 'CH02', '第二章 核心概念', 2, '核心知识点', '2026-03-20 20:37:56', 1, '2026-03-20 20:37:56');

-- ----------------------------
-- Table structure for course_class_nameification
-- ----------------------------
DROP TABLE IF EXISTS `course_class_nameification`;
CREATE TABLE `course_class_nameification`  (
  `course_class_nameification_id` int NOT NULL AUTO_INCREMENT COMMENT '课程分类ID',
  `course_category` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程类别',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` int NOT NULL DEFAULT 1 COMMENT '创建用户ID',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`course_class_nameification_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '课程分类' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of course_class_nameification
-- ----------------------------
INSERT INTO `course_class_nameification` VALUES (1, '人文社科', '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');
INSERT INTO `course_class_nameification` VALUES (2, '职业技能', '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');
INSERT INTO `course_class_nameification` VALUES (3, '设计创意', '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');
INSERT INTO `course_class_nameification` VALUES (4, '商业管理', '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');
INSERT INTO `course_class_nameification` VALUES (5, '音乐艺术', '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');
INSERT INTO `course_class_nameification` VALUES (6, '中小学教育', '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');
INSERT INTO `course_class_nameification` VALUES (7, '生活兴趣', '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');
INSERT INTO `course_class_nameification` VALUES (8, '健康养生', '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');
INSERT INTO `course_class_nameification` VALUES (9, '科学技术', '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');
INSERT INTO `course_class_nameification` VALUES (10, '语言学习', '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');
INSERT INTO `course_class_nameification` VALUES (11, '考试认证', '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');
INSERT INTO `course_class_nameification` VALUES (12, '编程开发', '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');

-- ----------------------------
-- Table structure for course_information
-- ----------------------------
DROP TABLE IF EXISTS `course_information`;
CREATE TABLE `course_information`  (
  `course_information_id` int NOT NULL AUTO_INCREMENT COMMENT '课程信息ID',
  `course_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '课程编号',
  `course_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程名称',
  `course_category` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程类别',
  `teacher_user` int NULL DEFAULT 0 COMMENT '教师用户',
  `teachers_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师姓名',
  `class_name_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '上课时间',
  `difficulty_level` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '难度级别',
  `course_cover` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程封面',
  `course_introduction` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '课程简介',
  `course_specificss` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '课程详情',
  `hits` int NOT NULL DEFAULT 0 COMMENT '点击数',
  `praise_len` int NOT NULL DEFAULT 0 COMMENT '点赞数',
  `collect_len` int NOT NULL DEFAULT 0 COMMENT '收藏数',
  `comment_len` int NOT NULL DEFAULT 0 COMMENT '评论数',
  `examine_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '未审核' COMMENT '审核状态',
  `recommend` int NOT NULL DEFAULT 0 COMMENT '智能推荐',
  `check_item` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '检查项',
  `course_selection_information_limit_times` int NOT NULL DEFAULT 1 COMMENT '选课限制次数',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` int NOT NULL DEFAULT 1 COMMENT '创建用户ID',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`course_information_id`) USING BTREE,
  UNIQUE INDEX `course_number`(`course_number` ASC) USING BTREE,
  INDEX ` teacher_user_id`(`teacher_user` ASC) USING BTREE,
  CONSTRAINT ` teacher_user_id` FOREIGN KEY (`teacher_user`) REFERENCES `teacher_user` (`teacher_user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '课程信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of course_information
-- ----------------------------
INSERT INTO `course_information` VALUES (1, 'ST610', '金融投资入门', '公共必修课程', 1, '郑浩', '周二15:00', '基础', '/api/upload/1816338127933931521.jpg', '课程简介1', '此处可上传文字、图片、视频、超链接等内容区1', 519, 629, 158, 0, '已通过', 0, '', 1, '2026-02-13 14:08:36', 1, '2026-03-27 19:21:41');
INSERT INTO `course_information` VALUES (2, 'MA205', '微观经济学原理', '研讨班课程', 2, '陈静', '周三10:15', '初级', '/api/upload/1868941158533562368.jpg', '课程简介2', '此处可上传文字、图片、视频、超链接等内容区2', 818, 172, 445, 0, '已通过', 0, '', 1, '2026-02-13 14:08:36', 1, '2026-03-27 19:24:18');
INSERT INTO `course_information` VALUES (3, 'AR335', 'Python编程基础', '跨学科综合课程', 3, '周敏', '周三8:50', '传奇', '/api/upload/1816337989677088768.jpg', '课程简介3', '此处可上传文字、图片、视频、超链接等内容区3', 632, 691, 330, 0, '已通过', 0, '', 1, '2026-02-13 14:08:36', 1, '2026-03-27 19:24:21');
INSERT INTO `course_information` VALUES (4, 'CH301', '跨文化沟通', '项目制课程', 1, '郑浩', '周一13:10', '专家', '/api/upload/1868941062601441280.jpg', '课程简介4', '此处可上传文字、图片、视频、超链接等内容区4', 298, 799, 90, 0, '已通过', 0, '', 1, '2026-02-13 14:08:36', 1, '2026-03-27 19:24:23');
INSERT INTO `course_information` VALUES (5, 'EC401', '数据结构与算法', '实验实践课程', 2, '陈静', '周四11:30', '精通', '/api/upload/1816338063287123969.jpg', '课程简介5', '此处可上传文字、图片、视频、超链接等内容区5', 925, 334, 465, 0, '已通过', 0, '', 1, '2026-02-13 14:08:36', 1, '2026-03-27 19:24:25');
INSERT INTO `course_information` VALUES (6, 'HI450', '数字艺术设计', '专业基础课程', 3, '周敏', '周四14:00', '大师', '/api/upload/1816338104672321537.jpg', '课程简介6', '此处可上传文字、图片、视频、超链接等内容区6', 324, 553, 969, 0, '已通过', 0, '', 1, '2026-02-13 14:08:36', 1, '2026-03-27 19:24:27');
INSERT INTO `course_information` VALUES (7, 'BI207', '环境科学导论', '专业选修课程', 1, '郑浩', '周五19:00', '进阶', '/api/upload/1816338179100246016.jpg', '课程简介7', '此处可上传文字、图片、视频、超链接等内容区7', 876, 691, 730, 0, '已通过', 0, '', 1, '2026-02-13 14:08:36', 1, '2026-03-27 19:24:29');
INSERT INTO `course_information` VALUES (8, 'EN123', '生物化学基础', '专业核心课程', 2, '陈静', '周五16:20', '中级', '/api/upload/1868941110714302465.jpg', '课程简介8', '此处可上传文字、图片、视频、超链接等内容区8', 337, 388, 866, 0, '已通过', 0, '', 1, '2026-02-13 14:08:36', 1, '2026-03-27 19:24:30');
INSERT INTO `course_information` VALUES (9, 'PS520', '公共演讲技巧', '创新创业课程', 3, '周敏', '周二9:30', '殿堂', '/api/upload/1816337971155042305.jpg', '课程简介9', '此处可上传文字、图片、视频、超链接等内容区9', 139, 235, 862, 0, '已通过', 0, '', 1, '2026-02-13 14:08:36', 1, '2026-03-27 19:24:32');
INSERT INTO `course_information` VALUES (10, 'PH110', '世界历史概览', '国际学分课程', 1, '郑浩', '周日15:45', '高级', '/api/upload/1816338010740883456.jpg', '课程简介10', '此处可上传文字、图片、视频、超链接等内容区10', 23, 162, 984, 0, '已通过', 0, '', 1, '2026-02-13 14:08:36', 1, '2026-03-27 19:24:34');
INSERT INTO `course_information` VALUES (11, 'GE150', '基础心理学', '在线开放课程', 2, '陈静', '周六9:00', '宗师', '/api/upload/1816338153888284673.jpg', '课程简介11', '此处可上传文字、图片、视频、超链接等内容区11', 348, 360, 42, 0, '已通过', 0, '', 1, '2026-02-13 14:08:36', 1, '2026-03-27 19:24:38');
INSERT INTO `course_information` VALUES (12, 'CS101', '创意写作入门', '通识教育课程', 3, '周敏', '周一8:00', '入门', '/api/upload/1816337949390798849.jpg', '课程简介12', '此处可上传文字、图片、视频、超链接等内容区12', 956, 250, 720, 0, '已通过', 0, '', 1, '2026-02-13 14:08:36', 1, '2026-03-27 19:24:39');
INSERT INTO `course_information` VALUES (13, 'SN001', 'test001', '人文社科', 1, '郑浩', '17.20', '5', '/api/upload/屏幕截图 2025-12-29 163643.png', '111', '', 0, 0, 0, 0, '已通过', 0, NULL, 1, '2026-02-24 15:44:11', 5, '2026-03-27 19:24:42');

-- ----------------------------
-- Table structure for course_selection_information
-- ----------------------------
DROP TABLE IF EXISTS `course_selection_information`;
CREATE TABLE `course_selection_information`  (
  `course_selection_information_id` int NOT NULL AUTO_INCREMENT COMMENT '选课信息ID',
  `course_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程编号',
  `course_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程名称',
  `course_category` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程类别',
  `teacher_user` int NULL DEFAULT 0 COMMENT '教师用户',
  `teachers_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师姓名',
  `student_users` int NULL DEFAULT 0 COMMENT '学生用户',
  `student_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学生姓名',
  `number_of_elective_courses` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '选课人数',
  `course_selection_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '选课说明',
  `examine_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '未审核' COMMENT '审核状态',
  `examine_reply` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '审核回复',
  `lecture_record_limit_times` int NOT NULL DEFAULT 0 COMMENT '授课限制次数',
  `teaching_resources_limit_times` int NOT NULL DEFAULT 0 COMMENT '教学资源限制次数',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` int NOT NULL DEFAULT 1 COMMENT '创建用户ID',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `extra` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '额外信息',
  `source_table` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '来源表',
  `source_id` int NULL DEFAULT 0 COMMENT '来源ID',
  `source_user_id` int NULL DEFAULT 0 COMMENT '来源用户',
  PRIMARY KEY (`course_selection_information_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '选课信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of course_selection_information
-- ----------------------------
INSERT INTO `course_selection_information` VALUES (1, 'BI207', 'Python编程基础', '在线开放课程', 0, '吴强', 0, '刘洋', '选课人数1', '选课说明1', '已通过', '', 0, 0, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36', NULL, NULL, 0, 0);
INSERT INTO `course_selection_information` VALUES (2, 'ST610', '数据结构与算法', '专业选修课程', 0, '孙丽', 0, '陈静', '选课人数2', '选课说明2', '已通过', '', 0, 0, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36', NULL, NULL, 0, 0);
INSERT INTO `course_selection_information` VALUES (3, 'AR335', '微观经济学原理', '专业核心课程', 0, '王芳', 0, '吴磊', '选课人数3', '选课说明3', '已通过', '', 0, 0, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36', NULL, NULL, 0, 0);
INSERT INTO `course_selection_information` VALUES (4, 'GE150', '基础心理学', '创新创业课程', 0, '李娜', 0, '王芳', '选课人数4', '选课说明4', '已通过', '', 0, 0, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36', NULL, NULL, 0, 0);
INSERT INTO `course_selection_information` VALUES (5, 'CH301', '世界历史概览', '跨学科综合课程', 0, '陈静', 0, '张华', '选课人数5', '选课说明5', '已通过', '', 0, 0, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36', NULL, NULL, 0, 0);
INSERT INTO `course_selection_information` VALUES (6, 'PS520', '公共演讲技巧', '研讨班课程', 0, '刘洋', 0, '孙悦', '选课人数6', '选课说明6', '已通过', '', 0, 0, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36', NULL, NULL, 0, 0);
INSERT INTO `course_selection_information` VALUES (7, 'HI450', '数字艺术设计', '专业基础课程', 0, '马琳', 0, '周敏', '选课人数7', '选课说明7', '已通过', '', 0, 0, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36', NULL, NULL, 0, 0);
INSERT INTO `course_selection_information` VALUES (8, 'EC401', '环境科学导论', '项目制课程', 0, '周敏', 0, '郑浩', '选课人数8', '选课说明8', '已通过', '', 0, 0, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36', NULL, NULL, 0, 0);
INSERT INTO `course_selection_information` VALUES (9, 'EN123', '生物化学基础', '国际学分课程', 0, '朱涛', 0, '黄伟', '选课人数9', '选课说明9', '已通过', '', 0, 0, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36', NULL, NULL, 0, 0);
INSERT INTO `course_selection_information` VALUES (10, 'MA205', '跨文化沟通', '公共必修课程', 0, '郑浩', 0, '林娜', '选课人数10', '选课说明10', '已通过', '', 0, 0, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36', NULL, NULL, 0, 0);
INSERT INTO `course_selection_information` VALUES (11, 'PH110', '金融投资入门', '实验实践课程', 0, '赵磊', 0, '赵强', '选课人数11', '选课说明11', '已通过', '', 0, 0, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36', NULL, NULL, 0, 0);
INSERT INTO `course_selection_information` VALUES (12, 'CS101', '创意写作入门', '通识教育课程', 0, '张伟', 0, '李明', '选课人数12', '选课说明12', '已通过', '', 0, 0, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36', NULL, NULL, 0, 0);
INSERT INTO `course_selection_information` VALUES (13, 'CH301', '跨文化沟通', '项目制课程', 0, '郑浩', 2, '吴磊', '1', '', '未审核', '', 0, 0, '2026-02-24 15:40:40', 2, '2026-02-24 15:40:40', NULL, 'course_information', 4, 2);

-- ----------------------------
-- Table structure for course_work
-- ----------------------------
DROP TABLE IF EXISTS `course_work`;
CREATE TABLE `course_work`  (
  `course_work_id` int NOT NULL AUTO_INCREMENT COMMENT '课程作业ID',
  `course_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程编号',
  `course_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程名称',
  `course_category` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程类别',
  `teacher_user` int NULL DEFAULT 0 COMMENT '教师用户',
  `teachers_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师姓名',
  `student_users` int NULL DEFAULT 0 COMMENT '学生用户',
  `student_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学生姓名',
  `arrangement_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '布置编号',
  `job_title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '作业标题',
  `deadline_for_submission` date NULL DEFAULT NULL COMMENT '提交期限',
  `job_requirements` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '作业要求',
  `scoring_criteria` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '评分标准',
  `job_submission_rate` double(8, 2) NULL DEFAULT 0.00 COMMENT '作业提交率',
  `student_homework_limit_times` int NOT NULL DEFAULT 1 COMMENT '提交作业限制次数',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` int NOT NULL DEFAULT 1 COMMENT '创建用户ID',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `extra` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '额外信息',
  `source_table` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '来源表',
  `source_id` int NULL DEFAULT 0 COMMENT '来源ID',
  `source_user_id` int NULL DEFAULT 0 COMMENT '来源用户',
  PRIMARY KEY (`course_work_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '课程作业' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of course_work
-- ----------------------------
INSERT INTO `course_work` VALUES (1, 'EC401', '公共演讲技巧', '国际学分课程', 0, '马琳', 0, '吴磊', 'E5', '《城市垃圾分类政策实施效果评估》', '2026-02-13', '作业要求1', '评分标准1', 1.00, 1, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `course_work` VALUES (2, 'PS520', '金融投资入门', '专业选修课程', 0, '孙丽', 0, '陈静', 'I9', '《社交媒体对青少年心理健康的影响分析》', '2026-02-13', '作业要求2', '评分标准2', 2.00, 1, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `course_work` VALUES (3, 'PH110', '环境科学导论', '专业核心课程', 0, '朱涛', 0, '林娜', 'F6', '《短视频平台对流行文化传播的作用研究》', '2026-02-13', '作业要求3', '评分标准3', 3.00, 1, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `course_work` VALUES (4, 'EN123', '世界历史概览', '实验实践课程', 0, '陈静', 0, '王芳', 'D4', '《企业数字化转型中的风险管理策略》', '2026-02-13', '作业要求4', '评分标准4', 4.00, 1, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `course_work` VALUES (5, 'HI450', 'Python编程基础', '项目制课程', 0, '周敏', 0, '黄伟', 'J10', '《区块链技术在金融领域的应用与挑战》', '2026-02-13', '作业要求5', '评分标准5', 5.00, 1, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `course_work` VALUES (6, 'BI207', '数据结构与算法', '在线开放课程', 0, '吴强', 0, '张华', 'B2', '《乡村振兴背景下农村电商发展模式分析》', '2026-02-13', '作业要求6', '评分标准6', 6.00, 1, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `course_work` VALUES (7, 'CH301', '基础心理学', '专业基础课程', 0, '刘洋', 0, '郑浩', 'C3', '《文艺复兴时期艺术与科学的关系探讨》', '2026-02-13', '作业要求7', '评分标准7', 7.00, 1, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `course_work` VALUES (8, 'AR335', '微观经济学原理', '研讨班课程', 0, '李娜', 0, '刘洋', 'G7', '《跨文化交际中的非语言沟通差异研究》', '2026-02-13', '作业要求8', '评分标准8', 8.00, 1, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `course_work` VALUES (9, 'MA205', '数字艺术设计', '跨学科综合课程', 0, '赵磊', 0, '孙悦', 'L12', '《全球气候变化政策比较研究》', '2026-02-13', '作业要求9', '评分标准9', 9.00, 1, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `course_work` VALUES (10, 'ST610', '生物化学基础', '公共必修课程', 0, '郑浩', 0, '赵强', 'K11', '《唐诗中的自然意象与文化内涵》', '2026-02-13', '作业要求10', '评分标准10', 10.00, 1, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `course_work` VALUES (11, 'GE150', '跨文化沟通', '创新创业课程', 0, '王芳', 0, '周敏', 'H8', '《 CRISPR基因编辑技术的伦理与法律边界》', '2026-02-13', '作业要求11', '评分标准11', 11.00, 1, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `course_work` VALUES (12, 'CS101', '创意写作入门', '通识教育课程', 0, '张伟', 0, '李明', 'A1', '《人工智能伦理问题研究》', '2026-02-13', '作业要求12', '评分标准12', 12.00, 1, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);

-- ----------------------------
-- Table structure for exam_question_database
-- ----------------------------
DROP TABLE IF EXISTS `exam_question_database`;
CREATE TABLE `exam_question_database`  (
  `exam_question_id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `subject_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL COMMENT '科目名称',
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '类型',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '题目',
  `question_item` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '选项',
  `answer` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '参考答案',
  `score` double(8, 2) NULL DEFAULT NULL COMMENT '总分',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`exam_question_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 55 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '试题库' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of exam_question_database
-- ----------------------------
INSERT INTO `exam_question_database` VALUES (3, '科目1', '单选题', '以下哪种颜色不属于三原色？', 'A. 红色\nB. 绿色\nC. 紫色\nD. 蓝色', 'C. 紫色', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (4, '科目1', '单选题', '计算机中负责存储临时数据的部件是（ ）。', 'A. 硬盘\nB. 内存\nC. 显卡\nD. 电源', 'B. 内存', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (5, '科目1', '单选题', '在Excel中，用于计算总和的函数是（ ）。', 'A. AVERAGE()\nB. SUM()\nC. MAX()\nD. COUNT()', 'B. SUM()', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (6, '科目1', '单选题', '以下哪种文件格式是视频格式？', 'A. MP3\nB. JPG\nC. MP4\nD. DOCX', 'C. MP4', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (7, '科目1', '单选题', '“WWW”是以下哪个术语的缩写？', 'A. World Wide Web\nB. Wireless Web World\nC. Web World Wide\nD. Wide World Web', 'A. World Wide Web', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (8, '科目1', '单选题', '以下哪种设备属于输入设备？', 'A. 显示器\nB. 打印机\nC. 键盘\nD. 音箱', 'C. 键盘', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (9, '科目1', '单选题', '在Word中，调整文字大小的选项在哪个菜单？', 'A. 插入\nB. 页面布局\nC. 字体\nD. 审阅', 'C. 字体', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (10, '科目1', '单选题', '在数学中，圆的周长公式是（ ）。', 'A. πr²\nB. 2πr\nC. 4πr\nD. πd', 'B. 2πr', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (11, '科目1', '单选题', '以下哪种语言不属于编程语言？', 'A. Python\nB. Java\nC. HTML\nD. Excel', 'D. Excel', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (12, '科目1', '单选题', '以下哪种动物不属于猫科？', 'A. 狮子\nB. 老虎\nC. 狼\nD. 猎豹', 'C. 狼', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (13, '科目1', '单选题', '水的化学式是（ ）。', 'A. CO2\nB. H2O\nC. O2\nD. NaCl', 'B. H2O', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (14, '科目1', '单选题', '在Excel中，筛选数据的功能在哪个选项卡？', 'A. 开始\nB. 插入\nC. 数据\nD. 视图', 'C. 数据', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (15, '科目1', '单选题', '以下哪个国家不属于亚洲？', 'A. 日本\nB. 澳大利亚\nC. 印度\nD. 韩国', 'B. 澳大利亚', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (16, '科目1', '单选题', '计算机病毒主要通过什么传播？', 'A. 空气\nB. 网络和U盘\nC. 声音\nD. 光线', 'B. 网络和U盘', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (17, '科目1', '单选题', '以下哪个品牌主要生产CPU？', 'A.NVIDIA\nB.Intel\nC. AMD\nD. 三星', 'B.Intel', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (18, '科目1', '单选题', '在浏览器中，用于清除缓存数据的快捷键是？', 'A.F5\nB.Ctrl+F5\nC. Ctrl+H\nD. Ctrl+Shift+Delete', 'D. Ctrl+Shift+Delete', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (19, '科目1', '单选题', '人体每天需要喝多少毫升水？（健康建议量）', 'A. 500-1000ml\nB. 1500-2000ml\nC. 2500-3000ml\nD. 4000ml以上', 'B. 1500-2000ml', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (20, '科目1', '单选题', '以下哪种生活习惯最有利于预防颈椎病？', 'A. 长时间低头玩手机\nB. 保持正确坐姿，定时活动颈部\nC. 睡高枕头\nD. 长期保持同一姿势工作', 'B. 保持正确坐姿，定时活动颈部', 10.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (21, '科目1', '多选题', '下列哪些是常见的操作系统？（ ）', 'A. Windows\nB. Photoshop\nC. Linux\nD. macOS', 'A. Windows|C. Linux|D. macOS', 20.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (22, '科目1', '多选题', '以下哪些是中国的传统节日？（ ）', 'A. 圣诞节\nB. 春节\nC. 端午节\nD. 万圣节', 'B. 春节|C. 端午节', 20.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (23, '科目1', '多选题', '下列哪些设备可以连接Wi-Fi？（ ）', 'A. 智能手机\nB. 智能电视\nC. 普通电风扇\nD. 无线耳机', 'A. 智能手机|B. 智能电视|D. 无线耳机', 20.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (24, '科目1', '多选题', '以下哪些是搜索引擎？（ ）', 'A. Google\nB. Facebook\nC. Bing\nD. YouTube', 'A. Google|C. Bing', 20.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (25, '科目1', '多选题', '下列哪些是常见的数据存储单位？（ ）', 'A. GB\nB. MHz\nC. TB\nD. KB', 'A. GB|C. TB|D. KB', 20.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (26, '科目1', '多选题', '下列哪些是常见的编程语言？（ ）', 'A. Python\nB. Java\nC. Excel\nD. HTML', 'A. Python|B. Java', 20.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (27, '科目1', '多选题', '下列哪些是中国的传统节日？（ ）', 'A. 春节\nB. 圣诞节\nC. 中秋节\nD. 感恩节', 'A. 春节|C. 中秋节', 20.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (28, '科目1', '多选题', '下列哪些设备有触摸屏功能？（ ）', 'A. 智能手机\nB. 传统电视\nC. 平板电脑\nD. 台式电脑（无触屏）', 'A. 智能手机|C. 平板电脑', 20.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (29, '科目1', '多选题', '下列哪些是合法的电子邮件地址组成部分？（ ）', 'A.@符号\nB.空格\nC.点号(.)\nD.下划线(_)', 'A.@符号|C.点号(.)|D.下划线(_)', 20.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (30, '科目1', '多选题', '下列哪些行为可能导致电脑中毒？（ ）', 'A.下载不明来源软件\nB.点击陌生链接\nC. 使用正版杀毒软件\nD.插入他人U盘', 'A.下载不明来源软件|B.点击陌生链接|D.插入他人U盘', 20.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (31, '科目1', '判断题', '太阳是太阳系的中心天体。（ ）', 'A.是\nB.否', 'A.是', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (32, '科目1', '判断题', '硬盘和内存的作用完全相同。（ ）', 'A.是\nB.否', 'B.否', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (33, '科目1', '判断题', 'HTML是一种编程语言。（ ）', 'A.是\nB.否', 'B.否', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (34, '科目1', '判断题', '1GB等于1024MB。（ ）', 'A.是\nB.否', 'A.是', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (35, '科目1', '判断题', 'PDF是一种可编辑的文档格式。（ ）', 'A.是\nB.否', 'B.否', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (36, '科目1', '判断题', '所有的哺乳动物都生活在陆地上。（ ）', 'A.是\nB.否', 'B.否', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (37, '科目1', '判断题', 'Wi-Fi和蓝牙都是无线通信技术。（ ）', 'A.是\nB.否', 'A.是', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (38, '科目1', '判断题', '\"云计算\"是指通过网络提供计算服务。（ ）', 'A.是\nB.否', 'A.是', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (39, '科目1', '判断题', '所有网站都以\"www\"开头。（ ）', 'A.是\nB.否', 'B.否', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (40, '科目1', '判断题', '路由器的主要功能是放大WiFi信号。（ ）', 'A.是\nB.否', 'B.否', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (41, '科目1', '填空题', '计算机中最小的存储单位是______。', '', '位（bit）', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (42, '科目1', '填空题', '在Excel中，求平均值的函数是______。', '', 'AVERAGE（）', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (43, '科目1', '填空题', '计算机存储容量的基本单位是______。', '', '字节（Byte）', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (44, '科目1', '填空题', '在Word中，粘贴的快捷键是______。', '', 'Ctrl+V', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (45, '科目1', '填空题', '中国最长的河流是______。', '', '长江', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (46, '科目1', '填空题', '世界卫生组织建议成年人每天食盐摄入量不超过______克。', '', '5', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (47, '科目1', '填空题', '人体正常体温范围是______℃。', '', '36-37', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (48, '科目1', '填空题', '鸡蛋在常温下保存不宜超过______天。', '', '7', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (49, '科目1', '填空题', '睡眠不足容易导致______激素分泌紊乱。', '', '褪黑素', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (50, '科目1', '填空题', '中国居民膳食指南建议每天摄入______种以上食物。', '', '12', 5.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (51, '科目1', '主观题', '请简述互联网对现代生活的影响（不少于100字）。', '', '互联网极大改变了人们的生活方式，例如：信息获取更便捷（如搜索引擎）、沟通效率提升（如社交软件）、商业模式革新（如电子商务）。同时，它也带来隐私安全等挑战。', 15.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (52, '科目1', '主观题', '家庭急救箱中应该常备哪些物品？请列出10种必需品并说明用途。', '', '创可贴（小伤口处理）\n碘伏棉签（消毒）\n弹性绷带（包扎）\n体温计（发热监测）\n退烧药（如布洛芬）', 15.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (53, '科目1', '主观题', '论述信息技术对现代教育的影响。', '', '积极：资源丰富（MOOC）、个性化学习（AI测评）\n挑战：数字鸿沟、信息过载', 15.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `exam_question_database` VALUES (54, '科目1', '主观题', '请设计一个家庭垃圾分类实施方案。', '', '四分类法：\n可回收物（蓝色）：纸类、塑料、玻璃等\n有害垃圾（红色）：电池、过期药品\n厨余垃圾（绿色）：食物残渣\n其他垃圾（灰色）：受污染物品', 15.00, '2026-02-13 14:08:35', '2026-02-13 14:08:35');

-- ----------------------------
-- Table structure for hits
-- ----------------------------
DROP TABLE IF EXISTS `hits`;
CREATE TABLE `hits`  (
  `hits_id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '点赞ID',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '点赞人',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `source_table` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '来源字段',
  `source_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '来源ID',
  PRIMARY KEY (`hits_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 57 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户点击' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of hits
-- ----------------------------
INSERT INTO `hits` VALUES (1, 5, '2026-02-24 15:31:26', '2026-02-24 15:31:26', 'course_information', 'course_information_id', 1);
INSERT INTO `hits` VALUES (2, 5, '2026-02-24 15:31:43', '2026-02-24 15:31:43', 'course_information', 'course_information_id', 2);
INSERT INTO `hits` VALUES (3, 5, '2026-02-24 15:31:48', '2026-02-24 15:31:48', 'course_information', 'course_information_id', 3);
INSERT INTO `hits` VALUES (4, 2, '2026-02-24 15:40:36', '2026-02-24 15:40:36', 'course_information', 'course_information_id', 4);
INSERT INTO `hits` VALUES (5, 2, '2026-02-24 15:40:42', '2026-02-24 15:40:42', 'course_information', 'course_information_id', 4);
INSERT INTO `hits` VALUES (6, 5, '2026-02-24 15:42:56', '2026-02-24 15:42:56', 'course_information', 'course_information_id', 4);
INSERT INTO `hits` VALUES (7, 0, '2026-03-16 19:59:53', '2026-03-16 19:59:53', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (8, 0, '2026-03-16 20:00:20', '2026-03-16 20:00:20', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (9, 0, '2026-03-16 20:46:15', '2026-03-16 20:46:15', 'course_information', NULL, 1);
INSERT INTO `hits` VALUES (10, 0, '2026-03-20 00:46:11', '2026-03-20 00:46:11', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (11, 0, '2026-03-20 00:51:22', '2026-03-20 00:51:22', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (12, 0, '2026-03-20 00:51:44', '2026-03-20 00:51:44', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (13, 0, '2026-03-20 00:52:05', '2026-03-20 00:52:05', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (14, 0, '2026-03-20 00:52:11', '2026-03-20 00:52:11', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (15, 0, '2026-03-20 00:54:23', '2026-03-20 00:54:23', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (16, 0, '2026-03-20 00:59:14', '2026-03-20 00:59:14', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (17, 0, '2026-03-20 00:59:33', '2026-03-20 00:59:33', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (18, 0, '2026-03-20 01:00:09', '2026-03-20 01:00:09', 'course_information', NULL, 1);
INSERT INTO `hits` VALUES (19, 0, '2026-03-20 02:02:42', '2026-03-20 02:02:42', 'course_information', NULL, 13);
INSERT INTO `hits` VALUES (20, 0, '2026-03-20 13:53:35', '2026-03-20 13:53:35', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (21, 0, '2026-03-20 17:44:53', '2026-03-20 17:44:53', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (22, 0, '2026-03-20 17:45:18', '2026-03-20 17:45:18', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (23, 0, '2026-03-20 17:49:12', '2026-03-20 17:49:12', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (24, 0, '2026-03-20 17:49:30', '2026-03-20 17:49:30', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (25, 0, '2026-03-20 17:52:39', '2026-03-20 17:52:39', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (26, 0, '2026-03-20 17:52:46', '2026-03-20 17:52:46', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (27, 0, '2026-03-20 18:01:41', '2026-03-20 18:01:41', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (28, 0, '2026-03-20 18:02:52', '2026-03-20 18:02:52', 'course_information', NULL, 13);
INSERT INTO `hits` VALUES (29, 0, '2026-03-20 18:03:03', '2026-03-20 18:03:03', 'course_information', NULL, 13);
INSERT INTO `hits` VALUES (30, 0, '2026-03-20 18:03:10', '2026-03-20 18:03:10', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (31, 0, '2026-03-20 18:04:38', '2026-03-20 18:04:38', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (32, 0, '2026-03-20 18:04:47', '2026-03-20 18:04:47', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (33, 0, '2026-03-20 18:05:09', '2026-03-20 18:05:09', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (34, 0, '2026-03-20 18:05:32', '2026-03-20 18:05:32', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (35, 0, '2026-03-20 18:05:51', '2026-03-20 18:05:51', 'course_information', NULL, 12);
INSERT INTO `hits` VALUES (36, 0, '2026-03-20 18:05:59', '2026-03-20 18:05:59', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (37, 0, '2026-03-20 18:06:09', '2026-03-20 18:06:09', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (38, 0, '2026-03-20 18:07:33', '2026-03-20 18:07:33', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (39, 0, '2026-03-20 18:07:37', '2026-03-20 18:07:37', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (40, 0, '2026-03-20 18:07:48', '2026-03-20 18:07:48', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (41, 0, '2026-03-20 18:08:03', '2026-03-20 18:08:03', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (42, 0, '2026-03-20 18:08:12', '2026-03-20 18:08:12', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (43, 0, '2026-03-20 18:09:23', '2026-03-20 18:09:23', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (44, 0, '2026-03-20 18:23:58', '2026-03-20 18:23:58', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (45, 0, '2026-03-20 18:25:23', '2026-03-20 18:25:23', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (46, 0, '2026-03-20 18:26:55', '2026-03-20 18:26:55', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (47, 0, '2026-03-20 18:32:22', '2026-03-20 18:32:22', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (48, 0, '2026-03-20 18:33:04', '2026-03-20 18:33:04', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (49, 0, '2026-03-20 18:35:14', '2026-03-20 18:35:14', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (50, 0, '2026-03-20 18:37:27', '2026-03-20 18:37:27', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (51, 0, '2026-03-20 19:31:08', '2026-03-20 19:31:08', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (52, 0, '2026-03-20 19:33:32', '2026-03-20 19:33:32', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (53, 0, '2026-03-20 19:42:17', '2026-03-20 19:42:17', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (54, 0, '2026-03-20 19:45:40', '2026-03-20 19:45:40', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (55, 0, '2026-03-20 19:50:45', '2026-03-20 19:50:45', 'course_information', NULL, 5);
INSERT INTO `hits` VALUES (56, 0, '2026-03-20 20:03:27', '2026-03-20 20:03:27', 'course_information', NULL, 13);

-- ----------------------------
-- Table structure for learning_behavior
-- ----------------------------
DROP TABLE IF EXISTS `learning_behavior`;
CREATE TABLE `learning_behavior`  (
  `learning_behavior_id` int NOT NULL AUTO_INCREMENT COMMENT '学习行为ID',
  `course_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程编号',
  `course_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程名称',
  `course_category` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程类别',
  `teacher_user` int NULL DEFAULT 0 COMMENT '教师用户',
  `teachers_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师姓名',
  `student_users` int NULL DEFAULT 0 COMMENT '学生用户',
  `student_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学生姓名',
  `study_date` date NULL DEFAULT NULL COMMENT '学习日期',
  `learning_duration` double(8, 2) NULL DEFAULT 0.00 COMMENT '学习时长',
  `learning_period` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学习时段',
  `watch_progress` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '观看进度',
  `learning_days` double(8, 2) NULL DEFAULT 0.00 COMMENT '学习天数',
  `study_habit` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学习习惯',
  `learn_to_punch_in` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '学习打卡',
  `learning_report` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学习报告',
  `vuser_ideo_completion_rate` double(8, 2) NULL DEFAULT 0.00 COMMENT '视频完成率',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` int NOT NULL DEFAULT 1 COMMENT '创建用户ID',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `extra` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '额外信息',
  `source_table` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '来源表',
  `source_id` int NULL DEFAULT 0 COMMENT '来源ID',
  `source_user_id` int NULL DEFAULT 0 COMMENT '来源用户',
  PRIMARY KEY (`learning_behavior_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '学习行为' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of learning_behavior
-- ----------------------------
INSERT INTO `learning_behavior` VALUES (1, 'EN123', '跨文化沟通', '研讨班课程', 0, '陈静', 0, '林娜', '2026-02-13', 1.00, '19:00-20:30', '92%', 1.00, '深度阅读', '学习打卡1', '', 1.00, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `learning_behavior` VALUES (2, 'PS520', '金融投资入门', '项目制课程', 0, '朱涛', 0, '吴磊', '2026-02-13', 2.00, '21:00-22:30', '58%', 2.00, '限时练习', '学习打卡2', '', 2.00, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `learning_behavior` VALUES (3, 'CH301', '公共演讲技巧', '实验实践课程', 0, '刘洋', 0, '孙悦', '2026-02-13', 3.00, '23:00-0:30', '42%', 3.00, '教学相长', '学习打卡3', '', 3.00, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `learning_behavior` VALUES (4, 'PH110', '世界历史概览', '专业选修课程', 0, '马琳', 0, '张华', '2026-02-13', 4.00, '1:00-2:30', '8%', 4.00, '思维导图', '学习打卡4', '', 4.00, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `learning_behavior` VALUES (5, 'GE150', 'Python编程基础', '专业基础课程', 0, '吴强', 0, '赵强', '2026-02-13', 5.00, '5:00-6:30', '30%', 5.00, '定期自测', '学习打卡5', '', 5.00, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `learning_behavior` VALUES (6, 'MA205', '数字艺术设计', '创新创业课程', 0, '郑浩', 0, '陈静', '2026-02-13', 6.00, '3:00-4:30', '50%', 6.00, '环境管理', '学习打卡6', '', 6.00, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `learning_behavior` VALUES (7, 'BI207', '基础心理学', '在线开放课程', 0, '孙丽', 0, '刘洋', '2026-02-13', 7.00, '13:00-14:30', '85%', 7.00, '分散学习', '学习打卡7', '', 7.00, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `learning_behavior` VALUES (8, 'EC401', '数据结构与算法', '跨学科综合课程', 0, '王芳', 0, '黄伟', '2026-02-13', 8.00, '17:00-18:30', '23%', 8.00, '错题整理', '学习打卡8', '', 8.00, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `learning_behavior` VALUES (9, 'ST610', '微观经济学原理', '公共必修课程', 0, '周敏', 0, '郑浩', '2026-02-13', 9.00, '10:00-11:30', '73%', 9.00, '健康作息', '学习打卡9', '', 9.00, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `learning_behavior` VALUES (10, 'HI450', '生物化学基础', '国际学分课程', 0, '李娜', 0, '周敏', '2026-02-13', 10.00, '8:00-9:30', '15%', 10.00, '目标分解', '学习打卡10', '', 10.00, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `learning_behavior` VALUES (11, 'AR335', '环境科学导论', '专业核心课程', 0, '赵磊', 0, '王芳', '2026-02-13', 11.00, '15:00-16:30', '65%', 11.00, '主动提问', '学习打卡11', '', 11.00, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `learning_behavior` VALUES (12, 'CS101', '创意写作入门', '通识教育课程', 0, '张伟', 0, '李明', '2026-02-13', 12.00, '6:00-7:30', '0%', 12.00, '定时复习', '学习打卡12', '', 12.00, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `learning_behavior` VALUES (13, NULL, NULL, NULL, 0, NULL, 2, 'yonghu1', '2026-03-20', 0.00, '上午', NULL, 0.00, NULL, '已打卡', NULL, 0.00, '2026-03-20 01:32:41', 2, '2026-03-20 01:32:41', NULL, NULL, 0, 0);

-- ----------------------------
-- Table structure for lecture_record
-- ----------------------------
DROP TABLE IF EXISTS `lecture_record`;
CREATE TABLE `lecture_record`  (
  `lecture_record_id` int NOT NULL AUTO_INCREMENT COMMENT '授课记录ID',
  `course_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程编号',
  `course_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程名称',
  `course_category` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程类别',
  `teacher_user` int NULL DEFAULT 0 COMMENT '教师用户',
  `teachers_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师姓名',
  `student_users` int NULL DEFAULT 0 COMMENT '学生用户',
  `student_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学生姓名',
  `lecture_title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '授课标题',
  `lecture_time` datetime NULL DEFAULT NULL COMMENT '授课时间',
  `teaching_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '授课内容',
  `lecture_documents` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '授课文件',
  `learning_behavior_limit_times` int NOT NULL DEFAULT 0 COMMENT '学习打卡限制次数',
  `student_evaluation_limit_times` int NOT NULL DEFAULT 1 COMMENT '评价限制次数',
  `course_work_limit_times` int NOT NULL DEFAULT 0 COMMENT '布置作业限制次数',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` int NOT NULL DEFAULT 1 COMMENT '创建用户ID',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `extra` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '额外信息',
  `source_table` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '来源表',
  `source_id` int NULL DEFAULT 0 COMMENT '来源ID',
  `source_user_id` int NULL DEFAULT 0 COMMENT '来源用户',
  PRIMARY KEY (`lecture_record_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '授课记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lecture_record
-- ----------------------------
INSERT INTO `lecture_record` VALUES (1, 'CH301', '数字艺术设计', '专业选修课程', 0, '孙丽', 0, '郑浩', '人工智能导论：理解AI的核心概念', '2026-02-13 14:08:37', '授课内容1', '', 0, 1, 0, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `lecture_record` VALUES (2, 'EN123', '环境科学导论', '实验实践课程', 0, '朱涛', 0, '陈静', '数据分析基础：Excel与可视化技巧', '2026-02-13 14:08:37', '授课内容2', '', 0, 1, 0, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `lecture_record` VALUES (3, 'MA205', '生物化学基础', '项目制课程', 0, '马琳', 0, '林娜', '金融基础知识：理财与投资入门', '2026-02-13 14:08:37', '授课内容3', '', 0, 1, 0, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `lecture_record` VALUES (4, 'ST610', '跨文化沟通', '研讨班课程', 0, '王芳', 0, '张华', '高效时间管理：提升工作与生活效率', '2026-02-13 14:08:37', '授课内容4', '', 0, 1, 0, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `lecture_record` VALUES (5, 'BI207', '微观经济学原理', '国际学分课程', 0, '郑浩', 0, '赵强', '跨文化沟通：全球化背景下的交流策略', '2026-02-13 14:08:37', '授课内容5', '', 0, 1, 0, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `lecture_record` VALUES (6, 'PS520', '数据结构与算法', '公共必修课程', 0, '刘洋', 0, '王芳', '项目管理实战：从规划到执行', '2026-02-13 14:08:37', '授课内容6', '', 0, 1, 0, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `lecture_record` VALUES (7, 'AR335', '世界历史概览', '跨学科综合课程', 0, '吴强', 0, '刘洋', 'Python编程入门：从零到一', '2026-02-13 14:08:37', '授课内容7', '', 0, 1, 0, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `lecture_record` VALUES (8, 'GE150', '金融投资入门', '专业基础课程', 0, '赵磊', 0, '黄伟', '公共演讲艺术：自信表达的秘诀', '2026-02-13 14:08:37', '授课内容8', '', 0, 1, 0, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `lecture_record` VALUES (9, 'HI450', '基础心理学', '创新创业课程', 0, '陈静', 0, '周敏', '心理健康维护：压力管理与情绪调节', '2026-02-13 14:08:37', '授课内容9', '', 0, 1, 0, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `lecture_record` VALUES (10, 'PH110', '公共演讲技巧', '在线开放课程', 0, '李娜', 0, '吴磊', '团队协作与领导力：打造高效团队', '2026-02-13 14:08:37', '授课内容10', '', 0, 1, 0, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `lecture_record` VALUES (11, 'EC401', 'Python编程基础', '专业核心课程', 0, '周敏', 0, '孙悦', '创新思维训练：突破常规的思考方法', '2026-02-13 14:08:37', '授课内容11', '', 0, 1, 0, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `lecture_record` VALUES (12, 'CS101', '创意写作入门', '通识教育课程', 0, '张伟', 0, '李明', '高效沟通技巧：职场表达的艺术', '2026-02-13 14:08:37', '授课内容12', '', 0, 1, 0, '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);

-- ----------------------------
-- Table structure for message_inform
-- ----------------------------
DROP TABLE IF EXISTS `message_inform`;
CREATE TABLE `message_inform`  (
  `inform_id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '通知ID',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '通知人ID',
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '标题',
  `state` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '状态',
  `type` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '分类',
  `content` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '内容',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`inform_id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '通知记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of message_inform
-- ----------------------------
INSERT INTO `message_inform` VALUES (1, 9999, '课程信息', '1', '消息', 'yonghu4-yonghu4提交了一条课程信息数据', '2026-02-24 15:44:11', '2026-02-24 15:44:11');

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice`  (
  `notice_id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `title` varchar(125) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '标题',
  `content` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '正文',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '公告' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of notice
-- ----------------------------
INSERT INTO `notice` VALUES (1, '系统维护通知', '<p>网站升级通知</p><p>尊敬的客户，为了提供更好的用户体验，我们将于本周三凌晨1:00-5:00进行系统维护升级，期间可能出现短暂服务中断。建议您提前保存操作数据，感谢您的理解与支持！</p>', '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `notice` VALUES (2, '新功能上线', '<p>搜索功能已优化升级！现已正式开放使用，支持关键词搜索，快去体验检索服务吧~</p>', '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `notice` VALUES (3, '客服时间调整', '<p>人工客服服务时间已延长为每日8:00-22:00（含节假日），智能客服24小时在线，随时为您解答问题。</p>', '2026-02-13 14:08:35', '2026-02-13 14:08:35');
INSERT INTO `notice` VALUES (4, '规范提示', '<p>请遵守《用户行为守则》：禁止发布广告、虚假信息及不当内容。共同维护友善的网络环境，违规账号将受到限制。</p>', '2026-02-13 14:08:35', '2026-02-13 14:08:35');

-- ----------------------------
-- Table structure for praise
-- ----------------------------
DROP TABLE IF EXISTS `praise`;
CREATE TABLE `praise`  (
  `praise_id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '点赞ID',
  `user_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '点赞人',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `source_table` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '来源字段',
  `source_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '来源ID',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '点赞状态:1为点赞，0已取消',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`praise_id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `praise_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '点赞' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of praise
-- ----------------------------

-- ----------------------------
-- Table structure for progress
-- ----------------------------
DROP TABLE IF EXISTS `progress`;
CREATE TABLE `progress`  (
  `progress_id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '进度ID',
  `user_id` mediumint NULL DEFAULT NULL COMMENT '用户ID',
  `title` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '标题',
  `source_table` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '来源字段',
  `source_id` int NULL DEFAULT NULL COMMENT '来源ID',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`progress_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '进度表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of progress
-- ----------------------------

-- ----------------------------
-- Table structure for releasing_notices
-- ----------------------------
DROP TABLE IF EXISTS `releasing_notices`;
CREATE TABLE `releasing_notices`  (
  `notices_id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '通知ID',
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '通知标题',
  `type` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '通知方式',
  `content` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '通知内容',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`notices_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '通知发布' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of releasing_notices
-- ----------------------------

-- ----------------------------
-- Table structure for sensitive_vocabulary
-- ----------------------------
DROP TABLE IF EXISTS `sensitive_vocabulary`;
CREATE TABLE `sensitive_vocabulary`  (
  `sensitive_vocabulary_id` int NOT NULL AUTO_INCREMENT COMMENT '敏感词汇ID',
  `sensitive_vocabulary` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '敏感词汇',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`sensitive_vocabulary_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '敏感词汇' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sensitive_vocabulary
-- ----------------------------

-- ----------------------------
-- Table structure for slides
-- ----------------------------
DROP TABLE IF EXISTS `slides`;
CREATE TABLE `slides`  (
  `slides_id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '轮播图ID',
  `title` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '标题',
  `content` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '内容',
  `url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '链接',
  `img` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '轮播图',
  `hits` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '点击量',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`slides_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '轮播图' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of slides
-- ----------------------------
INSERT INTO `slides` VALUES (1, '轮播图1', '内容1', 'https://www.baidu.com', '/api/upload/1969922401588215808.jpg', 484, '2026-02-13 14:08:39', '2026-02-13 14:08:39');
INSERT INTO `slides` VALUES (2, '轮播图2', '内容2', 'https://www.163.com', '/api/upload/1969922401609187328.jpg', 591, '2026-02-13 14:08:39', '2026-02-13 14:08:39');
INSERT INTO `slides` VALUES (3, '轮播图3', '内容3', 'https://www.jd.com', '/api/upload/1969922401625964545.jpg', 438, '2026-02-13 14:08:39', '2026-02-13 14:08:39');

-- ----------------------------
-- Table structure for student_evaluation
-- ----------------------------
DROP TABLE IF EXISTS `student_evaluation`;
CREATE TABLE `student_evaluation`  (
  `student_evaluation_id` int NOT NULL AUTO_INCREMENT COMMENT '学生评价ID',
  `course_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程编号',
  `course_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程名称',
  `course_category` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程类别',
  `teacher_user` int NULL DEFAULT 0 COMMENT '教师用户',
  `teachers_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师姓名',
  `student_users` int NULL DEFAULT 0 COMMENT '学生用户',
  `student_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学生姓名',
  `lecture_title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '授课标题',
  `evaluation_grade` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '评价等级',
  `evaluation_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '评价内容',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` int NOT NULL DEFAULT 1 COMMENT '创建用户ID',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `extra` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '额外信息',
  `source_table` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '来源表',
  `source_id` int NULL DEFAULT 0 COMMENT '来源ID',
  `source_user_id` int NULL DEFAULT 0 COMMENT '来源用户',
  PRIMARY KEY (`student_evaluation_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '学生评价' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of student_evaluation
-- ----------------------------
INSERT INTO `student_evaluation` VALUES (1, 'MA205', '数据结构与算法', '公共必修课程', 0, '马琳', 0, '林娜', '项目管理实战指南', '评价等级1', '评价内容1', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_evaluation` VALUES (2, 'CH301', '公共演讲技巧', '专业核心课程', 0, '陈静', 0, '吴磊', 'Python数据分析入门', '评价等级2', '评价内容2', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_evaluation` VALUES (3, 'PS520', '微观经济学原理', '研讨班课程', 0, '孙丽', 0, '王芳', '领导力发展与团队建设', '评价等级3', '评价内容3', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_evaluation` VALUES (4, 'PH110', '世界历史概览', '国际学分课程', 0, '李娜', 0, '陈静', '创新思维与问题解决', '评价等级4', '评价内容4', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_evaluation` VALUES (5, 'AR335', '跨文化沟通', '在线开放课程', 0, '朱涛', 0, '周敏', '短视频创作与运营实战', '评价等级5', '评价内容5', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_evaluation` VALUES (6, 'EN123', '基础心理学', '项目制课程', 0, '周敏', 0, '黄伟', '心理健康与压力管理', '评价等级6', '评价内容6', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_evaluation` VALUES (7, 'ST610', '生物化学基础', '实验实践课程', 0, '赵磊', 0, '郑浩', '商务英语与跨文化交流', '评价等级7', '评价内容7', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_evaluation` VALUES (8, 'EC401', '环境科学导论', '创新创业课程', 0, '王芳', 0, '赵强', '用户体验设计原理', '评价等级8', '评价内容8', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_evaluation` VALUES (9, 'BI207', '金融投资入门', '专业基础课程', 0, '吴强', 0, '刘洋', '人工智能基础与应用', '评价等级9', '评价内容9', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_evaluation` VALUES (10, 'GE150', '数字艺术设计', '跨学科综合课程', 0, '刘洋', 0, '张华', '金融理财与风险控制', '评价等级10', '评价内容10', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_evaluation` VALUES (11, 'HI450', 'Python编程基础', '专业选修课程', 0, '郑浩', 0, '孙悦', '数字营销策略解析', '评价等级11', '评价内容11', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_evaluation` VALUES (12, 'CS101', '创意写作入门', '通识教育课程', 0, '张伟', 0, '李明', '高效沟通技巧', '评价等级12', '评价内容12', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);

-- ----------------------------
-- Table structure for student_homework
-- ----------------------------
DROP TABLE IF EXISTS `student_homework`;
CREATE TABLE `student_homework`  (
  `student_homework_id` int NOT NULL AUTO_INCREMENT COMMENT '学生作业ID',
  `course_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程编号',
  `course_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程名称',
  `course_category` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程类别',
  `teacher_user` int NULL DEFAULT 0 COMMENT '教师用户',
  `teachers_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师姓名',
  `student_users` int NULL DEFAULT 0 COMMENT '学生用户',
  `student_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学生姓名',
  `arrangement_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '布置编号',
  `job_title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '作业标题',
  `date_of_submission` date NULL DEFAULT NULL COMMENT '提交日期',
  `job_file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '作业文件',
  `teacher_rating` double(8, 2) NULL DEFAULT 0.00 COMMENT '教师评分',
  `feedback_comments` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '反馈评语',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` int NOT NULL DEFAULT 1 COMMENT '创建用户ID',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `extra` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '额外信息',
  `source_table` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '来源表',
  `source_id` int NULL DEFAULT 0 COMMENT '来源ID',
  `source_user_id` int NULL DEFAULT 0 COMMENT '来源用户',
  PRIMARY KEY (`student_homework_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '学生作业' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of student_homework
-- ----------------------------
INSERT INTO `student_homework` VALUES (1, 'HI450', '基础心理学', '创新创业课程', 0, '陈静', 0, '黄伟', 'I9', '《社交媒体对青少年心理健康的影响分析》', '2026-02-13', '', 1.00, '反馈评语1', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_homework` VALUES (2, 'BI207', '数字艺术设计', '公共必修课程', 0, '吴强', 0, '周敏', 'E5', '《全球气候变化政策比较研究》', '2026-02-13', '', 2.00, '反馈评语2', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_homework` VALUES (3, 'MA205', '跨文化沟通', '研讨班课程', 0, '周敏', 0, '吴磊', 'G7', '《文艺复兴时期艺术与科学的关系探讨》', '2026-02-13', '', 3.00, '反馈评语3', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_homework` VALUES (4, 'CH301', '生物化学基础', '国际学分课程', 0, '郑浩', 0, '王芳', 'L12', '《城市垃圾分类政策实施效果评估》', '2026-02-13', '', 4.00, '反馈评语4', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_homework` VALUES (5, 'PH110', '世界历史概览', '实验实践课程', 0, '王芳', 0, '孙悦', 'H8', '《乡村振兴背景下农村电商发展模式分析》', '2026-02-13', '', 5.00, '反馈评语5', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_homework` VALUES (6, 'EN123', 'Python编程基础', '在线开放课程', 0, '赵磊', 0, '赵强', 'F6', '《跨文化交际中的非语言沟通差异研究》', '2026-02-13', '', 6.00, '反馈评语6', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_homework` VALUES (7, 'AR335', '环境科学导论', '专业选修课程', 0, '刘洋', 0, '张华', 'B2', '《企业数字化转型中的风险管理策略》', '2026-02-13', '', 7.00, '反馈评语7', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_homework` VALUES (8, 'EC401', '公共演讲技巧', '专业核心课程', 0, '朱涛', 0, '陈静', 'K11', '《唐诗中的自然意象与文化内涵》', '2026-02-13', '', 8.00, '反馈评语8', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_homework` VALUES (9, 'PS520', '金融投资入门', '跨学科综合课程', 0, '李娜', 0, '林娜', 'C3', '《区块链技术在金融领域的应用与挑战》', '2026-02-13', '', 9.00, '反馈评语9', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_homework` VALUES (10, 'GE150', '微观经济学原理', '项目制课程', 0, '马琳', 0, '郑浩', 'D4', '《 CRISPR基因编辑技术的伦理与法律边界》', '2026-02-13', '', 10.00, '反馈评语10', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_homework` VALUES (11, 'ST610', '数据结构与算法', '专业基础课程', 0, '孙丽', 0, '刘洋', 'J10', '《短视频平台对流行文化传播的作用研究》', '2026-02-13', '', 11.00, '反馈评语11', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);
INSERT INTO `student_homework` VALUES (12, 'CS101', '创意写作入门', '通识教育课程', 0, '张伟', 0, '李明', 'A1', '《人工智能伦理问题研究》', '2026-02-13', '', 12.00, '反馈评语12', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0);

-- ----------------------------
-- Table structure for student_users
-- ----------------------------
DROP TABLE IF EXISTS `student_users`;
CREATE TABLE `student_users`  (
  `student_users_id` int NOT NULL AUTO_INCREMENT COMMENT '学生用户ID',
  `student_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学生姓名',
  `student_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '学生学号',
  `student_mobile_phone` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '学生手机',
  `examine_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '已通过' COMMENT '审核状态',
  `user_id` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` int NOT NULL DEFAULT 1 COMMENT '创建用户ID',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`student_users_id`) USING BTREE,
  UNIQUE INDEX `student_number`(`student_number` ASC) USING BTREE,
  UNIQUE INDEX `student_mobile_phone`(`student_mobile_phone` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '学生用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of student_users
-- ----------------------------
INSERT INTO `student_users` VALUES (1, '吴磊', 'S012', '13800138009', '已通过', 2, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');
INSERT INTO `student_users` VALUES (2, '黄伟', 'S010', '13800138004', '已通过', 3, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');
INSERT INTO `student_users` VALUES (3, '林娜', 'S002', '13800138008', '已通过', 4, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');

-- ----------------------------
-- Table structure for subject
-- ----------------------------
DROP TABLE IF EXISTS `subject`;
CREATE TABLE `subject`  (
  `subject_id` int NOT NULL AUTO_INCREMENT COMMENT '科目ID',
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '科目名称',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`subject_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '科目' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of subject
-- ----------------------------
INSERT INTO `subject` VALUES (1, '科目1', '2026-02-13 14:08:35', '2026-02-13 14:08:35');

-- ----------------------------
-- Table structure for subject_exam
-- ----------------------------
DROP TABLE IF EXISTS `subject_exam`;
CREATE TABLE `subject_exam`  (
  `exam_id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '考试id',
  `subject_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '考试名称：[2,32]',
  `duration` int NULL DEFAULT NULL COMMENT '答题时长',
  `score` double(8, 2) NULL DEFAULT 0.00 COMMENT '总分',
  `status` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '状态：启用、禁用',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  `user_id` int NULL DEFAULT NULL COMMENT '出题人',
  `open_start` datetime NULL DEFAULT NULL COMMENT '开放开始时间',
  `open_end` datetime NULL DEFAULT NULL COMMENT '开放结束时间',
  `reuse_state` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '多次答题：启用、禁用',
  PRIMARY KEY (`exam_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '考试' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of subject_exam
-- ----------------------------
INSERT INTO `subject_exam` VALUES (5, '科目1', '试卷1', 90, 100.00, '启用', '2026-02-13 14:08:35', '2026-02-13 14:08:35', 1, '2026-01-01 00:00:00', '2026-12-31 23:59:59', '启用');
INSERT INTO `subject_exam` VALUES (6, '科目1', '试卷2', 60, 100.00, '启用', '2026-02-13 14:08:35', '2026-02-13 14:08:35', 1, '2026-01-01 00:00:00', '2026-12-31 23:59:59', '启用');
INSERT INTO `subject_exam` VALUES (7, '科目1', '试卷3', 60, 100.00, '启用', '2026-02-13 14:08:35', '2026-02-13 14:08:35', 1, '2026-01-01 00:00:00', '2026-12-31 23:59:59', '启用');

-- ----------------------------
-- Table structure for subject_exam_question
-- ----------------------------
DROP TABLE IF EXISTS `subject_exam_question`;
CREATE TABLE `subject_exam_question`  (
  `exam_question_id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '试题ID',
  `subject_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL COMMENT '科目名称',
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '类型',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '题目',
  `question_item` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '选项',
  `answer` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '参考答案',
  `score` double(8, 2) NULL DEFAULT NULL COMMENT '总分',
  `question_order` int NULL DEFAULT NULL COMMENT '排序',
  `exam_id` mediumint UNSIGNED NOT NULL COMMENT '所属试卷',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `answer_analysis` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '答案解析',
  PRIMARY KEY (`exam_question_id`) USING BTREE,
  INDEX `exam_id`(`exam_id` ASC) USING BTREE,
  CONSTRAINT `subject_exam_question_ibfk_1` FOREIGN KEY (`exam_id`) REFERENCES `subject_exam` (`exam_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 317 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '试题' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of subject_exam_question
-- ----------------------------
INSERT INTO `subject_exam_question` VALUES (287, '科目1', '单选题', '在数学中，圆的周长公式是（ ）。', 'A. πr²\nB. 2πr\nC. 4πr\nD. πd', 'B. 2πr', 10.00, 1, 5, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (288, '科目1', '单选题', '人体每天需要喝多少毫升水？（健康建议量）', 'A. 500-1000ml\nB. 1500-2000ml\nC. 2500-3000ml\nD. 4000ml以上', 'B. 1500-2000ml', 10.00, 3, 5, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (289, '科目1', '单选题', '以下哪种语言不属于编程语言？', 'A. Python\nB. Java\nC. HTML\nD. Excel', 'D. Excel', 10.00, 2, 5, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (290, '科目1', '多选题', '以下哪些是搜索引擎？（ ）', 'A. Google\nB. Facebook\nC. Bing\nD. YouTube', 'A. Google|C. Bing', 20.00, 4, 5, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (291, '科目1', '多选题', '下列哪些设备有触摸屏功能？（ ）', 'A. 智能手机\nB. 传统电视\nC. 平板电脑\nD. 台式电脑（无触屏）', 'A. 智能手机|C. 平板电脑', 20.00, 5, 5, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (292, '科目1', '多选题', '下列哪些是合法的电子邮件地址组成部分？（ ）', 'A.@符号\nB.空格\nC.点号(.)\nD.下划线(_)', 'A.@符号|C.点号(.)|D.下划线(_)', 20.00, 6, 5, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (293, '科目1', '判断题', '硬盘和内存的作用完全相同。（ ）', 'A.是\nB.否', 'B.否', 5.00, 7, 5, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (294, '科目1', '判断题', '太阳是太阳系的中心天体。（ ）', 'A.是\nB.否', 'A.是', 5.00, 8, 5, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (295, '科目1', '填空题', '计算机中最小的存储单位是______。', '', '位（bit）', 5.00, 9, 5, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (296, '科目1', '主观题', '请简述互联网对现代生活的影响（不少于100字）。', '', '互联网极大改变了人们的生活方式，例如：信息获取更便捷（如搜索引擎）、沟通效率提升（如社交软件）、商业模式革新（如电子商务）。同时，它也带来隐私安全等挑战。', 15.00, 10, 5, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (297, '科目1', '单选题', '水的化学式是（ ）。', 'A. CO2\nB. H2O\nC. O2\nD. NaCl', 'B. H2O', 10.00, 2, 6, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (298, '科目1', '单选题', '计算机病毒主要通过什么传播？', 'A. 空气\nB. 网络和U盘\nC. 声音\nD. 光线', 'B. 网络和U盘', 10.00, 3, 6, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (299, '科目1', '单选题', '以下哪种颜色不属于三原色？', 'A. 红色\nB. 绿色\nC. 紫色\nD. 蓝色', 'C. 紫色', 10.00, 1, 6, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (300, '科目1', '单选题', '计算机中负责存储临时数据的部件是（ ）。', 'A. 硬盘\nB. 内存\nC. 显卡\nD. 电源', 'B. 内存', 10.00, 5, 6, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (301, '科目1', '单选题', '在Excel中，筛选数据的功能在哪个选项卡？', 'A. 开始\nB. 插入\nC. 数据\nD. 视图', 'C. 数据', 10.00, 4, 6, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (302, '科目1', '多选题', '下列哪些是常见的数据存储单位？（ ）', 'A. GB\nB. MHz\nC. TB\nD. KB', 'A. GB|C. TB|D. KB', 20.00, 6, 6, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (303, '科目1', '多选题', '以下哪些是搜索引擎？（ ）', 'A. Google\nB. Facebook\nC. Bing\nD. YouTube', 'A. Google|C. Bing', 20.00, 7, 6, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (304, '科目1', '判断题', '\"云计算\"是指通过网络提供计算服务。（ ）', 'A.是\nB.否', 'A.是', 5.00, 8, 6, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (305, '科目1', '填空题', '在Excel中，求平均值的函数是______。', '', 'AVERAGE（）', 5.00, 9, 6, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (306, '科目1', '主观题', '论述信息技术对现代教育的影响。', '', '积极：资源丰富（MOOC）、个性化学习（AI测评）\n挑战：数字鸿沟、信息过载', 15.00, 10, 6, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (307, '科目1', '单选题', '以下哪种文件格式是视频格式？', 'A. MP3\nB. JPG\nC. MP4\nD. DOCX', 'C. MP4', 10.00, 1, 7, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (308, '科目1', '单选题', '计算机中负责存储临时数据的部件是（ ）。', 'A. 硬盘\nB. 内存\nC. 显卡\nD. 电源', 'B. 内存', 10.00, 2, 7, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (309, '科目1', '多选题', '以下哪些是搜索引擎？（ ）', 'A. Google\nB. Facebook\nC. Bing\nD. YouTube', 'A. Google|C. Bing', 20.00, 3, 7, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (310, '科目1', '多选题', '下列哪些是中国的传统节日？（ ）', 'A. 春节\nB. 圣诞节\nC. 中秋节\nD. 感恩节', 'A. 春节|C. 中秋节', 20.00, 4, 7, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (311, '科目1', '多选题', '下列哪些是常见的数据存储单位？（ ）', 'A. GB\nB. MHz\nC. TB\nD. KB', 'A. GB|C. TB|D. KB', 20.00, 5, 7, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (312, '科目1', '判断题', '硬盘和内存的作用完全相同。（ ）', 'A.是\nB.否', 'B.否', 5.00, 6, 7, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (313, '科目1', '判断题', 'PDF是一种可编辑的文档格式。（ ）', 'A.是\nB.否', 'B.否', 5.00, 7, 7, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (314, '科目1', '填空题', '计算机中最小的存储单位是______。', '', '位（bit）', 5.00, 8, 7, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (315, '科目1', '填空题', '在Excel中，求平均值的函数是______。', '', 'AVERAGE（）', 5.00, 9, 7, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);
INSERT INTO `subject_exam_question` VALUES (316, '科目1', '主观题', '论述信息技术对现代教育的影响。', '', '积极：资源丰富（MOOC）、个性化学习（AI测评）\n挑战：数字鸿沟、信息过载', 15.00, 10, 7, '2026-02-13 14:08:35', '2026-02-13 14:08:35', NULL);

-- ----------------------------
-- Table structure for subject_user_answer
-- ----------------------------
DROP TABLE IF EXISTS `subject_user_answer`;
CREATE TABLE `subject_user_answer`  (
  `user_answer_id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户答题ID',
  `user_id` mediumint NOT NULL COMMENT '用户ID',
  `exam_id` mediumint UNSIGNED NOT NULL DEFAULT 0 COMMENT '考试id',
  `score` double(8, 2) NULL DEFAULT 0.00 COMMENT '分数',
  `answers` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '答案',
  `score_detail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '评分详情',
  `objective_score` double(8, 2) NULL DEFAULT 0.00 COMMENT '客观题得分',
  `subjective_score` double(8, 2) NULL DEFAULT 0.00 COMMENT '主观题得分',
  `score_state` tinyint NULL DEFAULT 0 COMMENT '评分状态',
  `nickname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '提交人',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `comment_desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '评语',
  PRIMARY KEY (`user_answer_id`) USING BTREE,
  INDEX `exam_id`(`exam_id` ASC) USING BTREE,
  CONSTRAINT `subject_user_answer_ibfk_1` FOREIGN KEY (`exam_id`) REFERENCES `subject_exam` (`exam_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户答题' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of subject_user_answer
-- ----------------------------
INSERT INTO `subject_user_answer` VALUES (1, 2, 5, 0.00, '{\"287\":\"A\",\"288\":\"B\",\"289\":\"D\",\"290\":\"A\",\"291\":\"A,C\",\"292\":\"A,C,D\",\"293\":\"错误\",\"294\":\"正确\",\"295\":\"位\",\"296\":\"11\"}', NULL, 0.00, 0.00, 0, 'yonghu1', '2026-03-20 01:25:41', '2026-03-20 01:25:41', NULL);
INSERT INTO `subject_user_answer` VALUES (2, 2, 5, 33.00, '{\"287\":\"A\",\"288\":\"B\",\"289\":\"D\",\"290\":\"A\",\"291\":\"A,C\",\"292\":\"A,C,D\",\"293\":\"错误\",\"294\":\"正确\",\"295\":\"位\",\"296\":\"1111\"}', NULL, 33.00, 0.00, 0, 'yonghu1', '2026-03-20 01:30:12', '2026-03-20 01:30:12', NULL);

-- ----------------------------
-- Table structure for teacher_user
-- ----------------------------
DROP TABLE IF EXISTS `teacher_user`;
CREATE TABLE `teacher_user`  (
  `teacher_user_id` int NOT NULL AUTO_INCREMENT COMMENT '教师用户ID',
  `teachers_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师姓名',
  `teachers_work_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '教师工号',
  `teachers_mobile_phone` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '教师手机',
  `teacher_qualification` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师资质',
  `examine_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '未审核' COMMENT '审核状态',
  `user_id` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` int NOT NULL DEFAULT 1 COMMENT '创建用户ID',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`teacher_user_id`) USING BTREE,
  UNIQUE INDEX `teachers_work_number`(`teachers_work_number` ASC) USING BTREE,
  UNIQUE INDEX `teachers_mobile_phone`(`teachers_mobile_phone` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '教师用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of teacher_user
-- ----------------------------
INSERT INTO `teacher_user` VALUES (1, '郑浩', 'T002', '13077778888', '', '已通过', 5, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');
INSERT INTO `teacher_user` VALUES (2, '陈静', 'T011', '13755556666', '', '已通过', 6, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');
INSERT INTO `teacher_user` VALUES (3, '周敏', 'T006', '13222223333', '', '已通过', 7, '2026-02-13 14:08:36', 1, '2026-02-13 14:08:36');

-- ----------------------------
-- Table structure for teaching_resources
-- ----------------------------
DROP TABLE IF EXISTS `teaching_resources`;
CREATE TABLE `teaching_resources`  (
  `teaching_resources_id` int NOT NULL AUTO_INCREMENT COMMENT '教学资源ID',
  `chapter_id` int NOT NULL COMMENT '章节ID',
  `course_information_id` int NOT NULL COMMENT '课程ID（冗余字段，便于查询）',
  `resource_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '资源标题',
  `resource_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'video' COMMENT '资源类型：video/document/image/audio',
  `resource_file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '资源文件路径或URL',
  `resource_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '资源描述',
  `resource_order` int NULL DEFAULT 0 COMMENT '资源排序',
  `duration` int NULL DEFAULT 0 COMMENT '视频时长（秒），仅视频类型有效',
  `file_size` bigint NULL DEFAULT 0 COMMENT '文件大小（字节）',
  `hits` int NULL DEFAULT 0 COMMENT '点击数',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` int NULL DEFAULT 1 COMMENT '创建用户ID',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `teacher_user_id` int NOT NULL COMMENT '教师用户ID',
  `teacher_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师姓名（冗余，便于查询）',
  `status` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'draft' COMMENT '状态：draft/published/archived',
  `is_public` tinyint(1) NULL DEFAULT 1 COMMENT '是否公开',
  `access_level` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'all' COMMENT '访问级别：all/enrolled/teacher',
  PRIMARY KEY (`teaching_resources_id`) USING BTREE,
  INDEX `chapter_id`(`chapter_id` ASC) USING BTREE,
  INDEX `course_id`(`course_information_id` ASC) USING BTREE,
  INDEX `idx_teacher_user_id`(`teacher_user_id` ASC) USING BTREE,
  CONSTRAINT `fk_teaching_resources_teacher` FOREIGN KEY (`teacher_user_id`) REFERENCES `teacher_user` (`teacher_user_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `teaching_resources_ibfk_1` FOREIGN KEY (`chapter_id`) REFERENCES `course_chapter` (`chapter_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `teaching_resources_ibfk_2` FOREIGN KEY (`course_information_id`) REFERENCES `course_information` (`course_information_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '教学资源（重新设计）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of teaching_resources
-- ----------------------------
INSERT INTO `teaching_resources` VALUES (1, 1, 1, '金融投资基本概念讲解', 'video', '/api/upload/video/finance_basic.mp4', '详细讲解金融投资的核心定义、分类及入门原则', 1, 900, 102400000, 256, '2026-03-20 20:40:00', 1, '2026-03-20 20:40:00', 1, '郑浩', 'published', 1, 'all');
INSERT INTO `teaching_resources` VALUES (2, 1, 1, '金融投资入门讲义', 'document', '/api/upload/doc/finance_basic.pdf', '金融投资入门配套讲义，含知识点总结和习题', 2, 0, 20480000, 128, '2026-03-20 20:42:00', 1, '2026-03-20 20:42:00', 1, '郑浩', 'published', 1, 'all');
INSERT INTO `teaching_resources` VALUES (3, 2, 1, '投资进阶应用技巧音频解读', 'audio', '/api/upload/audio/finance_advance.mp3', '通勤可听的投资进阶技巧音频，提炼核心要点', 1, 600, 10240000, 89, '2026-03-20 20:45:00', 1, '2026-03-20 20:45:00', 1, '郑浩', 'published', 1, 'enrolled');
INSERT INTO `teaching_resources` VALUES (4, 3, 1, '实战项目案例分析图表', 'image', '/api/upload/img/finance_case.png', '投资实战项目的数据分析图表和案例拆解图', 1, 0, 5120000, 76, '2026-03-20 20:48:00', 1, '2026-03-20 20:48:00', 1, '郑浩', 'published', 1, 'enrolled');
INSERT INTO `teaching_resources` VALUES (5, 4, 2, '微观经济学入门导学课', 'video', '/api/upload/video/economics_basic.mp4', '微观经济学快速入门，讲解学科框架和学习方法', 1, 720, 81920000, 321, '2026-03-20 20:50:00', 1, '2026-03-20 20:50:00', 2, '陈静', 'published', 1, 'all');
INSERT INTO `teaching_resources` VALUES (6, 4, 2, '微观经济学入门习题集', 'document', '/api/upload/doc/economics_exercise.pdf', '配套入门习题，含选择题、简答题及答案解析', 2, 0, 15360000, 156, '2026-03-20 20:52:00', 1, '2026-03-20 20:52:00', 2, '陈静', 'published', 1, 'all');
INSERT INTO `teaching_resources` VALUES (7, 5, 2, '供给与需求核心概念解析', 'video', '/api/upload/video/economics_core.mp4', '深入讲解微观经济学核心：供给与需求曲线及应用', 1, 1080, 122880000, 289, '2026-03-20 20:55:00', 1, '2026-03-20 20:55:00', 2, '陈静', 'published', 1, 'enrolled');
INSERT INTO `teaching_resources` VALUES (8, 1, 3, 'Python环境搭建与基础语法', 'video', '/api/upload/video/python_basic.mp4', 'Python零基础环境搭建，讲解变量、数据类型等基础语法', 1, 1200, 153600000, 456, '2026-03-20 21:00:00', 1, '2026-03-20 21:00:00', 3, '周敏', 'published', 1, 'all');
INSERT INTO `teaching_resources` VALUES (9, 1, 3, 'Python基础语法代码示例', 'document', '/api/upload/doc/python_code.md', 'Python基础语法配套代码示例，可直接运行', 2, 0, 8192000, 234, '2026-03-20 21:02:00', 1, '2026-03-20 21:02:00', 3, '周敏', 'published', 1, 'all');
INSERT INTO `teaching_resources` VALUES (10, 1, 4, '跨文化沟通礼仪与技巧', 'audio', '/api/upload/audio/cross_culture.mp3', '跨文化沟通的核心礼仪和实用沟通技巧，适合职场学习', 1, 840, 12288000, 189, '2026-03-20 21:05:00', 1, '2026-03-20 21:05:00', 1, '郑浩', 'published', 1, 'enrolled');

-- ----------------------------
-- Table structure for teaching_resources_backup
-- ----------------------------
DROP TABLE IF EXISTS `teaching_resources_backup`;
CREATE TABLE `teaching_resources_backup`  (
  `teaching_resources_id` int NOT NULL DEFAULT 0 COMMENT '教学资源ID',
  `course_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程编号',
  `course_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程名称',
  `course_category` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '课程类别',
  `teacher_user` int NULL DEFAULT 0 COMMENT '教师用户',
  `teachers_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '教师姓名',
  `student_users` int NULL DEFAULT 0 COMMENT '学生用户',
  `student_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学生姓名',
  `resource_title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '资源标题',
  `resource_category` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '资源类别',
  `resource_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '资源内容',
  `resource_file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '资源文件',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` int NOT NULL DEFAULT 1 COMMENT '创建用户ID',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `extra` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '额外信息',
  `source_table` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '来源表',
  `source_id` int NULL DEFAULT 0 COMMENT '来源ID',
  `source_user_id` int NULL DEFAULT 0 COMMENT '来源用户',
  `chapter_id` int NULL DEFAULT 0 COMMENT '章节ID',
  `resource_order` int NULL DEFAULT 0 COMMENT '资源排序'
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of teaching_resources_backup
-- ----------------------------
INSERT INTO `teaching_resources_backup` VALUES (1, 'ST610', '世界历史概览', '跨学科综合课程', 0, '孙丽', 0, '陈静', '《趣味化学实验：生活中的科学探索》', '资源类别1', '资源内容1', '/video/resource1.mp4', '2026-02-13 14:08:37', 1, '2026-03-20 20:31:39', NULL, NULL, 0, 0, 1, 1);
INSERT INTO `teaching_resources_backup` VALUES (2, 'PS520', '基础心理学', '项目制课程', 0, '赵磊', 0, '张华', '《英语口语突破：情景对话与实战演练》', '资源类别2', '资源内容2', '/video/resource2.mp4', '2026-02-13 14:08:37', 1, '2026-03-20 20:31:39', NULL, NULL, 0, 0, 1, 2);
INSERT INTO `teaching_resources_backup` VALUES (3, 'GE150', '环境科学导论', '公共必修课程', 0, '王芳', 0, '赵强', '《地理探索：世界自然奇观与人文景观》', '资源类别3', '资源内容3', '/video/resource3.mp4', '2026-02-13 14:08:37', 1, '2026-03-20 20:31:39', NULL, NULL, 0, 0, 2, 1);
INSERT INTO `teaching_resources_backup` VALUES (4, 'CH301', '生物化学基础', '专业选修课程', 0, '李娜', 0, '林娜', '《心理健康教育：情绪管理与压力应对》', '资源类别4', '资源内容4', '', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0, 0, 0);
INSERT INTO `teaching_resources_backup` VALUES (5, 'HI450', '金融投资入门', '专业基础课程', 0, '朱涛', 0, '周敏', '《编程入门：Python基础与实践项目》', '资源类别5', '资源内容5', '', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0, 0, 0);
INSERT INTO `teaching_resources_backup` VALUES (6, 'EC401', '公共演讲技巧', '实验实践课程', 0, '周敏', 0, '黄伟', '《写作技巧提升：从构思到表达的完整指南》', '资源类别6', '资源内容6', '', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0, 0, 0);
INSERT INTO `teaching_resources_backup` VALUES (7, 'BI207', '数字艺术设计', '在线开放课程', 0, '马琳', 0, '刘洋', '《数学思维训练：逻辑推理与问题解决》', '资源类别7', '资源内容7', '', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0, 0, 0);
INSERT INTO `teaching_resources_backup` VALUES (8, 'MA205', '数据结构与算法', '研讨班课程', 0, '刘洋', 0, '郑浩', '《艺术鉴赏入门：从古典到现代的风格演变》', '资源类别8', '资源内容8', '', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0, 0, 0);
INSERT INTO `teaching_resources_backup` VALUES (9, 'PH110', 'Python编程基础', '创新创业课程', 0, '郑浩', 0, '吴磊', '《历史人物深度解读：影响时代的关键选择》', '资源类别9', '资源内容9', '', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0, 0, 0);
INSERT INTO `teaching_resources_backup` VALUES (10, 'EN123', '跨文化沟通', '国际学分课程', 0, '陈静', 0, '孙悦', '《生物多样性保护：生态系统与物种保育》', '资源类别10', '资源内容10', '', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0, 0, 0);
INSERT INTO `teaching_resources_backup` VALUES (11, 'AR335', '微观经济学原理', '专业核心课程', 0, '吴强', 0, '王芳', '《物理原理探究：实验验证与现象解析》', '资源类别11', '资源内容11', '', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0, 0, 0);
INSERT INTO `teaching_resources_backup` VALUES (12, 'CS101', '创意写作入门', '通识教育课程', 0, '张伟', 0, '李明', '《高效课堂：互动教学策略全解析》', '资源类别12', '资源内容12', '', '2026-02-13 14:08:37', 1, '2026-02-13 14:08:37', NULL, NULL, 0, 0, 0, 0);

-- ----------------------------
-- Table structure for upload
-- ----------------------------
DROP TABLE IF EXISTS `upload`;
CREATE TABLE `upload`  (
  `upload_id` int NOT NULL AUTO_INCREMENT COMMENT '上传ID',
  `name` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '文件名',
  `path` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '访问路径',
  `file` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '文件路径',
  `display` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '显示顺序',
  `father_id` int NULL DEFAULT 0 COMMENT '父级ID',
  `dir` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '文件夹',
  `type` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '文件类型',
  PRIMARY KEY (`upload_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文件上传' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of upload
-- ----------------------------
INSERT INTO `upload` VALUES (1, 'movie.mp4', '/upload/movie.mp4', '', NULL, 0, NULL, 'video');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `user_id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `state` smallint UNSIGNED NOT NULL DEFAULT 1 COMMENT '账户状态：(1可用|2异常|3已冻结|4已注销)',
  `user_group` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '所在用户组',
  `login_time` timestamp NULL DEFAULT NULL COMMENT '上次登录时间',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '手机号码',
  `phone_state` smallint UNSIGNED NOT NULL DEFAULT 0 COMMENT '手机认证：(0未认证|1审核中|2已认证)',
  `username` varchar(16) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '用户名',
  `nickname` varchar(16) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '' COMMENT '昵称',
  `password` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '密码',
  `email` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '' COMMENT '邮箱',
  `email_state` smallint UNSIGNED NOT NULL DEFAULT 0 COMMENT '邮箱认证：(0未认证|1审核中|2已认证)',
  `avatar` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '头像地址',
  `open_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '针对获取用户信息字段',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户账户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 1, '管理员', '2026-03-16 14:25:06', NULL, 0, 'admin', 'admin', 'asd123', '', 0, '/api/upload/admin_avatar.jpg', NULL, '2026-02-13 14:08:36');
INSERT INTO `user` VALUES (2, 1, '学生用户', '2026-03-10 23:01:10', NULL, 0, 'yonghu1', 'yonghu1', 'asd123', '', 0, '/api/upload/default_avatar.jpg', NULL, '2026-02-24 15:10:53');
INSERT INTO `user` VALUES (3, 1, '学生用户', NULL, NULL, 0, 'yonghu2', 'yonghu2', 'asd123', '', 0, '/api/upload/default_avatar.jpg', NULL, '2026-02-24 15:10:53');
INSERT INTO `user` VALUES (4, 1, '学生用户', NULL, NULL, 0, 'yonghu3', 'yonghu3', 'asd123', '', 0, '/api/upload/default_avatar.jpg', NULL, '2026-02-24 15:10:53');
INSERT INTO `user` VALUES (5, 1, '教师用户', '2026-02-24 15:41:05', NULL, 0, 'yonghu4', 'yonghu4', 'asd123', '', 0, '/api/upload/default_avatar.jpg', NULL, '2026-02-24 15:10:53');
INSERT INTO `user` VALUES (6, 1, '教师用户', NULL, NULL, 0, 'yonghu5', 'yonghu5', 'asd123', '', 0, '/api/upload/default_avatar.jpg', NULL, '2026-02-24 15:10:53');
INSERT INTO `user` VALUES (7, 1, '教师用户', NULL, NULL, 0, 'yonghu6', 'yonghu6', 'asd123', '', 0, '/api/upload/default_avatar.jpg', NULL, '2026-02-24 15:10:53');
INSERT INTO `user` VALUES (8, 1, '管理员', NULL, NULL, 0, 'admin001', '管理员', 'admin123', '', 0, NULL, NULL, '2026-03-16 20:24:14');

-- ----------------------------
-- Table structure for user_answer_wrong
-- ----------------------------
DROP TABLE IF EXISTS `user_answer_wrong`;
CREATE TABLE `user_answer_wrong`  (
  `user_answer_id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户错题ID',
  `subject_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL COMMENT '科目名称',
  `question_item` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL COMMENT '选项',
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL COMMENT '题目',
  `type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL DEFAULT NULL COMMENT '题目类型',
  `exam_id` mediumint UNSIGNED NOT NULL DEFAULT 0 COMMENT '考试ID',
  `score` double(8, 2) NULL DEFAULT 0.00 COMMENT '分数',
  `answers` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL COMMENT '用户提交的答案',
  `answer` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NULL COMMENT '参考答案',
  `score_detail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '评分详情',
  `objective_score` double(8, 2) NULL DEFAULT 0.00 COMMENT '客观题得分',
  `subjective_score` double(8, 2) NULL DEFAULT 0.00 COMMENT '主观题得分',
  `score_state` tinyint NULL DEFAULT 0 COMMENT '评分状态',
  `nickname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '提交人',
  `user_id` int NOT NULL COMMENT '提交人ID',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`user_answer_id`) USING BTREE,
  INDEX `exam_id`(`exam_id` ASC) USING BTREE,
  CONSTRAINT `user_answer_wrong_ibfk_1` FOREIGN KEY (`exam_id`) REFERENCES `subject_exam` (`exam_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户错题' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_answer_wrong
-- ----------------------------

-- ----------------------------
-- Table structure for user_group
-- ----------------------------
DROP TABLE IF EXISTS `user_group`;
CREATE TABLE `user_group`  (
  `group_id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户组ID',
  `display` smallint UNSIGNED NOT NULL DEFAULT 100 COMMENT '显示顺序',
  `name` varchar(16) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '名称',
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '描述',
  `source_table` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '来源字段',
  `source_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '来源ID',
  `register` smallint UNSIGNED NULL DEFAULT 0 COMMENT '注册位置',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`group_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户组' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_group
-- ----------------------------
INSERT INTO `user_group` VALUES (1, 100, '管理员', NULL, '', '', 0, 0, '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `user_group` VALUES (2, 100, '游客', NULL, '', '', 0, 0, '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `user_group` VALUES (3, 100, '学生用户', NULL, 'student_users', 'student_users_id', 0, 3, '2026-02-13 14:08:38', '2026-02-13 14:08:38');
INSERT INTO `user_group` VALUES (4, 100, '教师用户', NULL, 'teacher_user', 'teacher_user_id', 0, 1, '2026-02-13 14:08:38', '2026-02-13 14:08:38');

-- ----------------------------
-- View structure for v_teaching_resources_with_chapter
-- ----------------------------
DROP VIEW IF EXISTS `v_teaching_resources_with_chapter`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_teaching_resources_with_chapter` AS select `tr`.`teaching_resources_id` AS `teaching_resources_id`,`tr`.`chapter_id` AS `chapter_id`,`tr`.`course_information_id` AS `course_information_id`,`tr`.`resource_title` AS `resource_title`,`tr`.`resource_type` AS `resource_type`,`tr`.`resource_file` AS `resource_file`,`tr`.`resource_description` AS `resource_description`,`tr`.`resource_order` AS `resource_order`,`tr`.`duration` AS `duration`,`tr`.`file_size` AS `file_size`,`tr`.`hits` AS `hits`,`tr`.`create_time` AS `create_time`,`cc`.`chapter_name` AS `chapter_name`,`cc`.`chapter_number` AS `chapter_number`,`cc`.`chapter_order` AS `chapter_order`,`ci`.`course_name` AS `course_name` from ((`teaching_resources` `tr` left join `course_chapter` `cc` on((`tr`.`chapter_id` = `cc`.`chapter_id`))) left join `course_information` `ci` on((`tr`.`course_information_id` = `ci`.`course_information_id`))) order by `cc`.`chapter_order`,`tr`.`resource_order`;

SET FOREIGN_KEY_CHECKS = 1;
