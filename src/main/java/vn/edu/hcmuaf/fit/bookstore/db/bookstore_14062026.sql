/*
 Navicat Premium Dump SQL

 Source Server         : localhost
 Source Server Type    : MariaDB
 Source Server Version : 100432 (10.4.32-MariaDB)
 Source Host           : localhost:3306
 Source Schema         : bookstore

 Target Server Type    : MariaDB
 Target Server Version : 100432 (10.4.32-MariaDB)
 File Encoding         : 65001

 Date: 14/06/2026 13:52:19
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for books
-- ----------------------------
DROP TABLE IF EXISTS `books`;
CREATE TABLE `books`  (
  `b_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `p_id` int(10) UNSIGNED NOT NULL,
  `publish_year` int(11) NULL DEFAULT NULL,
  `dimensions` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `weight` decimal(38, 2) NULL DEFAULT NULL,
  `page_count` int(10) UNSIGNED NULL DEFAULT NULL,
  `format` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `original_price` decimal(38, 2) NULL DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `promotion_id` int(10) UNSIGNED NULL DEFAULT NULL,
  `sold_quantity` int(10) UNSIGNED NULL DEFAULT 0,
  `stock_quantity` int(10) UNSIGNED NOT NULL,
  `create_at` datetime NULL DEFAULT current_timestamp(),
  `update_at` datetime NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  `status` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`b_id`) USING BTREE,
  INDEX `category_id`(`category_id`) USING BTREE,
  INDEX `promotion_id`(`promotion_id`) USING BTREE,
  INDEX `p_id`(`p_id`) USING BTREE,
  FULLTEXT INDEX `idx_book_title_fulltext`(`title`),
  CONSTRAINT `books_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `books_ibfk_2` FOREIGN KEY (`promotion_id`) REFERENCES `promotions` (`promotion_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `books_ibfk_3` FOREIGN KEY (`p_id`) REFERENCES `publishers` (`p_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 145 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of books
-- ----------------------------
INSERT INTO `books` VALUES (1, 'Sách Nhà Giả Kim (Tái bản năm 2020)', 'Paulo Coelho', 13, 6, 2020, '13 x 20.5 cm', 300.00, 227, 'Bìa mềm', 79000.00, 'Nhà Giả Kim Tất cả những trải nghiệm trong chuyến phiêu du theo đuổi vận mệnh của mình đã giúp Santiago thấu hiểu được ý nghĩa sâu xa nhất của hạnh phúc, hòa hợp với vũ trụ và con người.Tiểu thuyết Nhà giả kim của Paulo Coelho như một câu chuyện cổ tích giản dị, nhân ái, giàu chất thơ, thấm đẫm những minh triết huyền bí của phương Đông. Trong lần xuất bản đầu tiên tại Brazil vào năm 1988, sách chỉ bán được 900 bản. Nhưng, với số phận đặc biệt của cuốn sách dành cho toàn nhân loại, vượt ra ngoài biên giới quốc gia, Nhà giả kim đã làm rung động hàng triệu tâm hồn, trở thành một trong những cuốn sách bán chạy nhất mọi thời đại, và có thể làm thay đổi cuộc đời người đọc.“Nhưng nhà luyện kim đan không quan tâm mấy đến những điều ấy. Ông đã từng thấy nhiều người đến rồi đi, trong khi ốc đảo và sa mạc vẫn là ốc đảo và sa mạc. Ông đã thấy vua chúa và kẻ ăn xin đi qua biển cát này, cái biển cát thường xuyên thay hình đổi dạng vì gió thổi nhưng vẫn mãi mãi là biển cát mà ông đã biết từ thuở nhỏ. Tuy vậy, tự đáy lòng mình, ông không thể không cảm thấy vui trước hạnh phúc của mỗi người lữ khách, sau bao ngày chỉ có cát vàng với trời xanh nay được thấy chà là xanh tươi hiện ra trước mắt. ‘Có thể Thượng đế tạo ra sa mạc chỉ để cho con người biết quý trọng cây chà là,’ ông nghĩ.” (trích đoạn)', NULL, 119, 140, '2021-06-01 00:00:00', '2026-06-14 09:11:42', 1);
INSERT INTO `books` VALUES (2, 'Xứ Tuyết', 'Kawabata Yasunari', 12, 6, 2024, '20.5 x 14 x 0.9 cm', 300.00, 180, 'Bìa mềm', 95500.00, 'Tình yêu luôn là chủ đề muôn thuở của văn học, hầu hết các tác phẩm của Yasunari Kawabata đều miêu tả tình yêu, nhưng chủ đề tình yêu của ông rất khác với chủ đề tình yêu trong văn chương truyền thống. Kawabata không nhấn mạnh bầu không khí vui vẻ kéo dài của tình yêu, cũng không nhấn mạnh sự sống chết và kết thúc bi thảm của tình yêu, mà thể hiện một tình yêu nhẹ nhàng và đa cảm. Nhiều mối tình trong tác phẩm của ông, các nhân vật từ đầu đến cuối chưa bao giờ dành cho nhau một lời yêu thương nào, tình cảm của đối phương dành cho nhau chỉ ở giai đoạn nhận thức lẫn nhau. Loại tình yêu này chỉ là một loại tình cảm cảm mến lẫn nhau, không có tình cảm biểu đạt, không có thề nguyền sống chết, cũng không có những lời yêu thương cuồng nhiệt, không có bốc đồng, không có phàn nàn và không có tiếc thương, tất cả lời nói và việc làm đều rất thờ ơ. Một tình yêu trong sáng và hững hờ, giữa cặp đôi không có vướng mắc phức tạp, cũng không có bi kịch tình yêu, mọi thứ diễn ra và kết thúc rất bình dị, nhưng lại vô cùng quyến rũ người đọc.', NULL, 82, 75, '2024-02-24 00:00:00', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (3, 'Sức Mạnh Của Sự Tử Tế (Tái bản năm 2022)', 'Linda Kaplan Thaler, Robin Koval', 16, 7, 2023, '20.5 x 14 x 0.9 cm', 320.00, 177, 'Bìa Mềm', 88400.00, 'Trong kinh doanh, tử tế không có nghĩa là thiếu quyết đoán hay cả nể… chẳng dễ mà thành được người tử tế, nhưng một khi đã được rồi thì bạn sẽ', NULL, 104, 64, '2024-04-16 00:00:00', '2026-06-01 10:53:13', 1);
INSERT INTO `books` VALUES (4, 'Những Chiếc Cầu Ở Quận Madison (Tái bản năm 2022)', 'Robert James Waller', 13, 5, 2023, '13 x 20.5 x 0.9 cm', 320.00, 166, 'Bìa Mềm', 71200.00, 'Câu chuyện bắt đầu bởi cuộc gặp gỡ định mệnh giữa nhiếp ảnh gia Robert Kincaid và Francesca – người phụ nữ nông thôn đã có gia đình. Những con người không thể tìm thấy nhau ở năm tháng tươi trẻ đã chạm nhau ở ngưỡng gần như chấp nhận sự sắp đặt của số phận. Tình yêu chỉ diễn ra trong 4 ngày, nhưng nó đủ cho cả cuộc đời. Nỗi đau êm đềm mà day dứt, âm thầm mà dai dẳng. Và dù chỉ có chiếc cầu ở quận Madison là nhân chứng duy nhất, tình yêu ấy vẫn bất diệt.', 4, 103, 69, '2024-04-14 00:00:00', '2026-05-30 15:26:21', 1);
INSERT INTO `books` VALUES (5, 'Atomic Habits - Thay Đổi Tí Hon, Hiệu Quả Bất Ngờ', 'James Clear', 22, 5, 2023, '14.5 x 20.5 x 2 cm', 320.00, 385, 'Bìa Mềm', 132300.00, 'Wall Street Journal Bestseller, USA Today Bestseller, Publisher Weekly Bestseller\n•  Nằm trong Top 20 tựa sách thể loại non-fiction bán chạy và được tìm đọc nhiều nhất của Amazon suốt 40 tuần tính đến tháng 9/2019', NULL, 100, 112, '2019-04-11 00:00:00', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (6, 'Ác Nữ Nửa Vời - Truyền Kì Hoán Hồn Đổi Xác - Tập 3 (Light novel)', 'Satsuki Nakamura, Kana Yuki', 12, 4, 2026, '13 x 19 x 2.5', 300.00, 496, 'Bìa mềm', 130000.00, 'Ác Nữ Nửa Vời - Truyền Kì Hoán Hồn Đổi Xác - Tập 3 (Light novel)\nCÂU CHUYỆN HOÁN ĐỔI RUNG CHUYỂN CẢ HẬU CUNG – MÀN HAI: “CHUYẾN XUẤT CUNG ĐẦU TIÊN” CHÍNH THỨC KHAI MÀN\n“Lễ hội cầu mùa lần này được tổ chức tại lãnh địa phía Nam!”\nĐiểm đến được chọn cho chuyến công du đầu tiên sau khi trở thành tú nữ, lại chính là quê nhà của kẻ bị ghét bỏ nhất trong cung - Chu Tuệ Nguyệt!\nKhông có một vị phi tần nào làm hậu thuẫn, Tuệ Nguyệt một mình tất bật chuẩn bị. Linh Lâm vừa hết lòng hỗ trợ, vừa háo hức mong chờ lần đầu được ra khỏi cung…\nThế nhưng…\nVì bị kẻ lạ mặt phá rối nghi lễ, Tuệ Nguyệt mất kiểm soát và bộc phát sức mạnh. Rốt cuộc lại… hoán đổi thân xác lần nữa!\nGiữa cơn hỗn loạn đó, dân làng toan bắt cóc Tuệ Nguyệt, còn Linh Lâm lại không hiểu vì sao lại cùng anh trai mình chủ động giơ tay chịu trói!?\nTrong khi Nghiêu Minh rơi vào tình cảnh không thể hành động, Thần Vũ lại một mình lần theo dấu vết, các ông anh trai của Linh Lâm ưa nuông chiều em gái sẽ khiến mọi thứ như nổ tung trong tập 3 này!\n***\n“Nữ chính là một người luôn tích cực và đầy nghị lực. Điều tuyệt vời nhất ở cô ấy là khả năng giữ cân bằng - giống như thành ngữ ‘vững như bàn thạch’.\nDù hành xử như ‘ác nữ’, nhưng cô ấy không bao giờ đi chệch khỏi con đường chính nghĩa. Chính điều đó khiến câu chuyện trở nên thật sảng khoái và cuốn hút!\nĐây là một nhân vật mà bạn chắc chắn sẽ muốn cổ vũ.”\n- HYUGANATSU, tác giả bộ truyện Dược sư tự sự.\n“Tôi nghĩ điều cuốn hút nhất vẫn là nhân vật Linh Lâm.\nHiếm có một nhân vật nào dễ mến đến vậy. Tôi đã say mê cô gái này, dù trước hay sau khi hoán đổi đều luôn hướng về phía trước, không nản lòng trong mọi cảnh ngộ. Điều tạo nên sự cuốn hút ở cô ấy, không chỉ là dáng vẻ đáng yêu mà còn ở sự kiên cường.\nNgay cả với nhân vật ‘phản diện’ cũng có rất nhiều điểm có thể đồng cảm, càng đọc càng thấy Tuệ Nguyệt ‘đáng ghét’ dần trở nên đáng yêu, điều đó thật không khỏi ghen tị.”\n- KEISUKE INOUE, đạo diễn anime Chuyển sinh thành tiểu thư phản diện độc ác trong otome game, Masamune báo thù.', 2, 0, 180, '2026-05-26 13:23:56', '2026-05-26 13:51:08', 1);
INSERT INTO `books` VALUES (7, 'Làm Bạn Với Cô Nàng Dễ Thương Nhì Lớp - Tập 4 (Bản giới hạn)', 'Takata', 12, 4, 2026, '13 x 19 x 2', 300.00, 392, 'Bìa mềm', 105000.00, 'Làm Bạn Với Cô Nàng Dễ Thương Nhì Lớp - Tập 4\nMùa xuân này, tôi - Maehara Maki, và “cô gái dễ thương nhì lớp” Asanagi Umi đã lên lớp 11.\nDù học khác lớp với Umi… nhưng 30 phút trước giờ đến trường vẫn là khoảng thời gian quý giá của đôi tình nhân chúng tôi. Những tin nhắn điện thoại gửi cho nhau từ phía bên kia hành lang cũng mang lại cảm giác mới mẻ. Tôi được bạn bè mới của Umi chào đón với tư cách là “cậu bạn trai”, vừa bối rối lại vừa rộn ràng mong đợi trước những mối quan hệ dần rộng mở… \nỞ lớp tôi, ngoài Amami còn có một nhân vật nổi bật khác: Arae Nagisa, người thường xuyên đi học muộn và luôn tỏ ra lạnh lùng. Dù Amami có bắt chuyện thì cô ấy cũng chỉ phớt lờ, khiến bầu không khí trong lớp khó có thể gọi là đồng lòng. Mà trong lúc ấy, giải đấu thể thao đối kháng giữa các lớp đang đến gần!?\nĐồng hành và xung đột. Thanh xuân và tình yêu cùng nảy nở trong tập 4.\nLàm Bạn Với Cô Nàng Dễ Thương Nhì Lớp - Tác phẩm chiến thắng Giải thưởng đặc biệt ở hạng mục Hài lãng mạn tại Cuộc thi tiểu thuyết trực tuyến Kakuyomu lần thứ 6. Ở hạng mục sách bunko của Giải thưởng Light Novel Next, tác phẩm xếp thứ 7 trong năm 2022 và thứ 1 trong năm 2023. Đây cũng là \"bộ light novel mới bán chạy nhất năm 2022 (theo KADOKAWA)\" và tính đến tháng 10 năm 2024 đã bán ra hơn 770.000 bản (tính cả bản sách điện tử).', NULL, 0, 130, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (8, 'Làm Bạn Với Cô Nàng Dễ Thương Nhì Lớp - Tập 4', 'Takata', 12, 4, 2026, '13 x 19 x 2', 300.00, 392, 'Bìa mềm', 105000.00, 'Làm Bạn Với Cô Nàng Dễ Thương Nhì Lớp - Tập 4\nMùa xuân này, tôi - Maehara Maki, và “cô gái dễ thương nhì lớp” Asanagi Umi đã lên lớp 11.\nDù học khác lớp với Umi… nhưng 30 phút trước giờ đến trường vẫn là khoảng thời gian quý giá của đôi tình nhân chúng tôi. Những tin nhắn điện thoại gửi cho nhau từ phía bên kia hành lang cũng mang lại cảm giác mới mẻ. Tôi được bạn bè mới của Umi chào đón với tư cách là “cậu bạn trai”, vừa bối rối lại vừa rộn ràng mong đợi trước những mối quan hệ dần rộng mở… \nỞ lớp tôi, ngoài Amami còn có một nhân vật nổi bật khác: Arae Nagisa, người thường xuyên đi học muộn và luôn tỏ ra lạnh lùng. Dù Amami có bắt chuyện thì cô ấy cũng chỉ phớt lờ, khiến bầu không khí trong lớp khó có thể gọi là đồng lòng. Mà trong lúc ấy, giải đấu thể thao đối kháng giữa các lớp đang đến gần!?\nĐồng hành và xung đột. Thanh xuân và tình yêu cùng nảy nở trong tập 4.\nLàm Bạn Với Cô Nàng Dễ Thương Nhì Lớp\n - Tác phẩm chiến thắng Giải thưởng đặc biệt ở hạng mục Hài lãng mạn tại Cuộc thi tiểu thuyết trực tuyến Kakuyomu lần thứ 6. Ở hạng mục sách bunko của Giải thưởng Light Novel Next, tác phẩm xếp thứ 7 trong năm 2022 và thứ 1 trong năm 2023. Đây cũng là \"bộ light novel mới bán chạy nhất năm 2022 (theo KADOKAWA)\" và tính đến tháng 10 năm 2024 đã bán ra hơn 770.000 bản (tính cả bản sách điện tử).', 5, 0, 140, '2026-05-26 13:23:56', '2026-05-26 13:51:16', 1);
INSERT INTO `books` VALUES (9, 'Người Tuyết Của Em Có Thể Sống Được Bao Lâu? - Tập 1', 'Trĩ Sở', 12, 9, 2026, '14.5 x 20.5 x 2.2', 300.00, 432, 'Bìa mềm', 189000.00, 'Người Tuyết Của Em Có Thể Sống Được Bao Lâu? - Tập 1\n[60 ngày 0 giờ 0 phút 0 giây]\nChiếc đồng hồ đếm ngược kỳ lạ bỗng xuất hiện trên tay cùng chẩn đoán ung thư tuyến thể - căn bệnh hiếm gặp đặc biệt là với một Beta - đã khiến cuộc sống của Chúc Tri Hy hoàn toàn đảo lộn.\nTừ một người tự do rong ruổi khắp thế giới, cậu đồng ý lời thúc giục đi xem mắt của cha như một bước chuẩn bị cho cái chết về mặt tinh thần.\nĐối diện với Phó Nhượng Di, một Alpha cấp S, ưu tú điển trai nhưng lạnh lùng như tảng băng cộng thêm tính nết khó ưa chỉ chực chờ mỉa mai mình, Chúc Tri Hy chẳng có chút hứng thú nào. Nhưng điều cậu không ngờ tới đã xảy ra. Đối tượng xem mắt mà cậu chỉ định gặp cho có lệ ấy lại chính là chiếc phao cứu sinh duy nhất của mình, bởi chiếc đồng hồ kia lập tức dừng lại ngay khoảnh khắc hai người vô tình chạm tay nhau!\nVậy là, người thì vì kéo dài mạng sống, người thì muốn chấm dứt những cuộc mai mối phiền phức, Chúc Tri Hy và Phó Nhượng Di bước vào mối quan hệ hôn nhân hợp đồng khô khan giữa hai con người tưởng chừng như không thể hòa hợp. \nThế nhưng chính những đối lập trong tính cách của người này lại dần lấp đầy khoảng trống trong tâm hồn của người kia. Hai trái tim xa lạ đã có những rung động đầy bất ngờ. Phó Nhượng Di có thực là một người lạnh lùng đến thế? Chiếc đồng hồ thay đổi ra sao khi những lần tiếp xúc ngày một trở nên gần gũi hơn? Hãy cùng Daisy khám phá mối quan hệ thú vị này trong tập 1 bộ truyện “Người tuyết của em có thể sống được bao lâu?” của tác giả Trĩ Sở nhé!', NULL, 0, 125, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (10, 'Minh Hôn', 'Lão Cổ', 12, 8, 2026, '14.5 x 20.5 x 1.2', 300.00, 232, 'Bìa mềm', 115000.00, 'Minh Hôn\n\"Hỉ phục đỏ rực, nến trắng soi đường.\nMột lời thề ước, định sẵn hai cõi âm dương.\nKẻ sống trao thân, người chết mượn phận.\nHóa ra, điều đáng sợ nhất không phải là cái chết, \nmà là khi trái tim ta đã ngủ yên dưới nấm mồ của một người khác.\"\nMinh Hôn\n - một hủ tục lấy danh nghĩa \"an ủi\" linh hồn người chết, giúp họ không cô đơn nơi chín suối, nhưng lại trở thành cánh cửa mở ra những hiện tượng kỳ bí không lời giải đáp. Từng bóng ma lẩn khuất, từng âm thanh kì quái và những cái chết trẻ đầy uẩn khúc, dần dần hé lộ ra một sự thật kinh hoàng.\nTrở lại với tác phẩm mới - \n“Minh Hôn”\n, tác giả Lão Cổ đã đem tới 4 mẩu chuyện mới hấp dẫn, hé lộ những số phận bi kịch và mối ràng buộc đầy tréo ngoe giữa người sống và những mảnh hồn đã bước sang cõi âm. Ở đó, người sống phải gánh lấy phần đời dang dở của kẻ đã khuất, còn người chết thì bị níu giữ bởi những toan tính của trần thế. Một chàng trai mang nợ trong mình, bị gia tộc giàu có giăng bẫy lừa kết hôn, cô gái đáng thương bỏ mạng tức tưởi dưới tay kẻ ác rồi bị bán xác, tất cả đều là để \"hợp táng\" cùng người chết yểu... Khi càng đào sâu vào những bí mật của từng nhân vật, người đọc lại càng phải tự đặt câu hỏi cho chính mình: Liệu “minh hôn” có thực sự giúp những linh hồn đã khuất an nghỉ hay chỉ là những vở kịch nơi người sống mượn danh linh hồn để đảo lộn thế gian? \nBằng lối kể chuyện dân dã mà cuốn hút, cuốn sách dẫn dắt người đọc từng bước chạm vào góc khuất u tối của những nghi thức dân gian. Khép lại “Minh Hôn”, dư âm còn sót lại trong lòng độc giả không chỉ là nỗi sợ, mà còn là một câu hỏi đầy day dứt và trăn trở: Đã có bao nhiêu bi kịch đã được nhân danh “truyền thống”, để rồi cả người sống lẫn kẻ chết trở thành những cái bóng “hiến tế” cho niềm tin mù quáng của kẻ khác...?\nMời bạn đi tìm câu trả lời trong \n“Minh Hôn”\n - cuốn tiểu thuyết mới nhất của tác giả Lão Cổ!', NULL, 0, 135, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (11, 'Ký Ức Của Tinh Vịnh Sư', 'Atsukawa Tatsumi', 12, 14, 2026, '14 x 20.5 x 2.5', 300.00, 508, 'Bìa mềm', 249000.00, 'Ký Ức Của Tinh Vịnh Sư\nTại ngôi làng hẻo lánh giữa núi rừng mang tên Mikasagi, một cộng đồng có tên Tinh Vịnh Hội đang tiến hành nghiên cứu khả năng dự đoán tương lai bằng thạch anh tím thì một vụ án mạng xảy ra ngay trong nội bộ, gây ra cái chết cho Đại Tinh Vịnh Sư Ishigami Akashi.\nĐiều kỳ lạ là hung thủ và hiện trường gây án đã được viên thạch anh tím ghi lại từ trước dưới dạng hình ảnh tiên tri…\nVì quá khó để giải thích với thế giới bên ngoài, nhiệm vụ điều tra được giao cho thanh tra Shido - một cảnh sát hình sự đang bị đình chỉ công tác và tự cấm túc tại quê nhà. Nhưng trước mặt anh không chỉ là một vụ giết người, mà còn là mối duyên nghiệt ngã bi kịch xoay quanh năng lực tiên tri, cùng một chứng cứ ngoại phạm hoàn hảo đến mức không thể phá vỡ.\nShido Yukio nửa tin nửa ngờ bắt đầu điều tra, nhưng những suy luận của anh luôn bị những hình ảnh dự đoán của viên thạch anh tím cản trở, khiến anh rơi vào thế lực bất tòng tâm…\nLiệu tương lai đã được tiên đoán có thực sự không thể thay đổi?\nMột tác phẩm trinh thám chính thống, đẹp đẽ nhưng thấm đẫm nỗi buồn, nơi định mệnh và lý trí đối đầu đến tận cùng.\nThông tin về tác phẩm:\n1. “Đã có hình ảnh tương lai rồi thì điều tra làm gì nữa?” Đây chính là cái bẫy lớn nhất của vụ án này.\n2. Shido không phủ nhận đoạn phim là giả. Anh chỉ tự đặt ra một câu hỏi “Nếu đây là tương lai, thì nó được nhìn từ đâu?”\n3. Điểm đặc biệt của cuốn sách là cách kể chuyện chậm rãi, chắc tay. Nhưng càng đọc, người ta càng bị cuốn vào cảm giác bất an: điều gì xảy ra khi một “bằng chứng hoàn hảo” khiến con người ngừng suy nghĩ?\n4. Sau khi gấp sách lại, điều đọng lại sâu sắc nhất là một cảm giác lạnh lẽo: rất nhiều bi kịch trong đời thực có lẽ cũng bắt đầu từ việc con người quá vội tin rằng mình “không còn lựa chọn nào khác”.\nThông tin tác giả\nATSUKAWA TATSUMI\n là một tiểu thuyết gia trinh thám người Nhật, sinh năm 1994 tại Tokyo. Anh tốt nghiệp Đại học Tokyo và ra mắt vào năm 2017 với tác phẩm \"Meitantei wa uso wo tsukanai\" (tạm dịch: Thám tử thiên tài không nói dối), một phần của một dự án tìm kiếm tài năng văn học (KAPPA TWO). Anh là một trong những tác giả trẻ được chú ý với các tác phẩm nhận được đánh giá cao và xuất hiện trong danh sách \n本格推理小説\n Best 10 (Top 10 tiểu thuyết trinh thám chính thống). Atsukawa nổi tiếng với những tiểu thuyết trinh thám phong cách cổ điển, thường khai thác các vụ án phòng kín và cốt truyện phức tạp.', NULL, 0, 150, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (12, 'Cấm Nói Chuyện Phong Nguyệt - Tập 1', 'Mộc Hề Nương', 12, 9, 2026, '15.7 x 24 x 2.5', 300.00, 498, 'Bìa mềm', 269000.00, 'Cấm Nói Chuyện Phong Nguyệt - Tập 1\nNửa đêm canh ba núi hoang lạnh\nHồng bạch song sát khiêng kiệu hoa\nKèn loa rền rĩ nhạc trống rộn\nCô dâu ác quỷ là ai ta?\nĐể giữ mạng, Bùi Hồi bất đắc dĩ phải ký Hồng lục thư bán mình cho quỷ, chịu đựng sự đeo bám của Tạ Tích - ác quỷ ngàn năm tuổi nổi danh hung ác. Sự dịu dàng lạ thường của ác quỷ khiến Bùi Hồi hoài nghi mục đích của y, nhưng những chuyện ma quái đầy hiểm nguy dồn dập xảy đến khiến cậu không khỏi trở nên dựa dẫm vào y, để rồi vì một phút yếu lòng mà sa vào cạm bẫy tinh vi ác quỷ đã dày công chuẩn bị... \nNhưng Bùi Hồi còn phải kế thừa gia sản, phấn đấu vươn lên cơ mà! Không được, cấm nói chuyện phong nguyệt!', NULL, 0, 120, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (13, 'Đèn Không Hắt Bóng (Tái bản năm 2026)', 'Watanabe Dzunichi', 12, 5, 2026, 'nan', 300.00, 516, 'Bìa mềm', 239000.00, 'Đèn Không Hắt Bóng (Tái bản năm 2026)\nĐèn Không Hắt Bóng\n không đơn thuần kể về đời sống bệnh viện mà còn là câu chuyện tình yêu lạnh lùng, bí ẩn và đau đớn.\nMối quan hệ giữa Noriko và bác sĩ Naoe phải chăng là tình yêu một chiều? Đứng bên cạnh vị bác sĩ tài hoa, hình ảnh của Noriko khá lặng lẽ. Yêu Naoe, tự nguyện gắn bó với anh, cô vẫn phải chứng kiến hàng loạt mối quan hệ bất thường của Naoe với những phụ nữ khác, từ vợ và con gái của bác sĩ viện trưởng, cô gái quán bar, cho đến nàng ca sĩ ngôi sao…\nNhưng đau khổ hơn hết, cô nhận ra Naoe là một pháo đài riêng, không cho cô thâm nhập, ngay cả những giây phút gần gũi nhất cả về thân xác lẫn tình cảm. Chỉ đến khi Naoe mất đi, bức màn bí mật mới được vén lên. Giữa bao nhiêu phụ nữ vây quanh, Naoe chỉ yêu một mình Noriko. Cô chính là mảnh gương cuộc đời để anh soi vào, là chỗ bấu víu duy nhất trong những cơn đau đớn tuyệt vọng vì cái chết gần kề…\nNhưng vì kiêu hãnh và xót thương, anh không bao giờ phơi bày sự thật với cô. Tình yêu bền bỉ của Noriko đã được đền đáp, dù muộn màng…', NULL, 0, 160, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (14, 'Phá Đảo Dị Giới Cùng Nữ Thần Không Tín Đồ - Tập 6', 'Osaki Isle', 12, 9, 2026, '13 x 19 x 1.6', 300.00, 328, 'Bìa mềm', 105000.00, 'Phá Đảo Dị Giới Cùng Nữ Thần Không Tín Đồ - Tập 6\nSau khi đánh bại Cổ long và bảo vệ thành công thành phố Nước Macallan, nghe theo lời tiên tri của Nữ thần Noah, Takatsuki Makoto chọn điểm đến tiếp theo là Mộc quốc Spring Rogue – quê hương của Lucy. Tại đây, Makoto có cơ hội gặp gỡ và chào hỏi gia đình Lucy. Nhưng niềm vui chưa kéo dài được bao lâu, cậu bỗng phát hiện những dấu hiệu cho thấy Ma vương sắp hồi sinh ở rừng Quỷ. Trong quá trình điều tra vụ việc này, cậu gặp không ít khó khăn với các thuộc hạ hùng mạnh đang hoạt động trong bóng tối của Ma vương. Họa vô đơn chí, một đội quân gồm hàng nghìn Undead do Ma tộc cấp cao chỉ huy bỗng đột kích vào địa phận Mộc quốc! Giữa cảnh nguy khốn ấy, Phù thủy Hồng Liên, chiến lực mạnh nhất đất nước bất ngờ xuất hiện sau nhiều năm đi biệt tăm, kích hoạt Hỏa ma pháp Thánh cấp – Quyền thiên sứ. Và rồi…\nHãy cùng theo dõi hành trình phá đảo Dị giới của Makoto và Nữ thần trong tập 6 này!', NULL, 0, 145, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (15, 'Hẹn Hò Với Người Siêu Dễ Thương Như Tớ Đi! - Tập 2', 'Mikami Kota', 12, 9, 2026, '13 x 19 x 1.2', 300.00, 224, 'Bìa mềm', 100000.00, 'Hẹn Hò Với Người Siêu Dễ Thương Như Tớ Đi! - Tập 2\nIzumi Yamato phải đóng giả làm một cặp với Nanamine Yuzu, cô gái nổi tiếng nhất lớp, để giải quyết mối quan hệ tay ba của cô ấy. Sau đó, mặc dù nhiều rắc rối đã được tháo gỡ và mọi thứ cũng đã hạ nhiệt được phần nào, họ vẫn phải tiếp tục làm cặp đôi để tránh bị nghi ngờ.\nChỉ ba tuần trước khi lễ hội văn hóa diễn ra, Yuzu và Yamato quyết định giúp đỡ câu lạc bộ bóng rổ đang bị chậm trễ trong việc chuẩn bị. Ở câu lạc bộ bóng rổ có một cô gái tên là Hiiragi Hinano, chính là người bạn mà Yamato vẫn luôn giữ khoảng cách kể từ khi vào cấp ba. Khi nghe Hinano kể về một khía cạnh khác của Yamato mà cô hoàn toàn không hề hay biết, Yuzu tỏ ra không vui chút nào. Tính tự luyến của cô nàng có vì vậy mà trầm trọng hơn chăng!? Với sự xuất hiện bất ngờ của người thứ ba, mối quan hệ lẽ ra là giả tạo này hy vọng sẽ có thêm nhiều màu sắc!? \nTất cả sẽ được giải đáp trong Tập 2 của câu chuyện thanh xuân đáng yêu, lãng mạn và đầy hài hước của cậu trai hướng nội và cô gái tự luyến xịn xò!!', 2, 0, 0, '2026-05-26 13:23:56', '2026-05-26 14:08:00', 1);
INSERT INTO `books` VALUES (16, '“Lạc” Giữa Tần Số Chữa Lành', 'Đang cập nhật', 14, 16, 2024, 'nan', 300.00, 224, 'Bìa mềm', 97000.00, '“LẠC” GIỮA TẦN SỐ CHỮA LÀNH\n - Cuốn sách cùng bạn trải qua vụn vỡ, cùng bạn trưởng thành.\n\n\nTheo thống kê của tổ chức Y tế Thế giới (WHO) cứ 20 người bình thường sẽ có 1 người từng trải qua giai đoạn trầm cảm. Và trong tất cả các thế hệ, Gen Z là nhóm có khả năng dễ gặp nhiều vấn đề về sức khỏe tâm lý nhất.   \n\n\nTại sao mình phải chịu cảnh bạo hành từ những người đáng ra phải yêu thương, chăm sóc mình? Tại sao mình không được lựa chọn sinh ra với cơ thể lành lặn? Tại sao người hiểu chuyện thường chịu thiệt thòi?\n  \n\n\nVới mong muốn thấu hiểu những tiếng kêu cứu từ nơi sâu thẳm vụn vỡ, nhóm Dự án TRẦM đã tạo ra \n““Lạc” giữa tần số chữa lành”\n. Cuốn sách là hành trình nhân vật Lạc ngao du đến những vùng đất mới, gặp gỡ những con người mới, chứng kiến và đồng cảm với nỗi đau của họ: những đứa trẻ bị bạo lực gia đình, những người bạn bị miệt thị ngoại hình, hội chứng sợ đám đông hay sang chấn liên thế hệ…   \n\n\nBằng 13 mẩu truyện ngắn, \n““Lạc” giữa tần số chữa lành”\n sẽ giúp bạn gọi tên những tổn thương tinh thần, xóa bỏ định kiến về sức khỏe tâm lý, từ đó thông cảm hơn cho hành động của những người “mắc kẹt trong hố đen” này. Cuốn sách là lòng ngưỡng mộ cho sự kiên cường và lời hứa đồng hành cho những ai đang bước đi trên hành trình chữa lành. Bởi vì sự hiện diện của bạn chính là món quà lớn nhất dành cho những người yêu thương bạn.   \n\n\nMong bạn thân mến sẽ nhận ra “Lạc” vừa mang ý nghĩa “Lạc lõng” vừa có hàm ý là “Lạc quan”. Hãy đi đến tận cùng của nỗi tuyệt vọng để biết rằng tuyệt vọng cũng đẹp như một bông hoa. Hi vọng khi cầm trên tay cuốn sách này, bạn sẽ thấy lòng mình thật nhẹ nhàng. Và đó cũng chính là lúc, những tần số chữa lành ngập tràn nơi trái tim vụn vỡ.', NULL, 0, 130, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (17, '(KSD-978604392608)TRONG PHÒNG CHỜ VỚI BÁC SĨ WYNN', 'Đang cập nhật', 14, 16, 2024, 'nan', 300.00, 345, 'Bìa mềm', 111500.00, 'Tác giả:\nBS Wynn Huỳnh Trần', 1, 0, 140, '2026-05-26 13:23:56', '2026-05-26 13:51:00', 1);
INSERT INTO `books` VALUES (18, '12 Cách Yêu', 'Đang cập nhật', 14, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 99000.00, '12 CÁCH YÊU\n\n\n\n\nVới \n12 Cách Yêu\n, đây là lần đầu tiên các chòm sao được cụ thể hóa thành những nhân vật trong các truyện ngắn tình yêu lãng mạn. Với những nét tính cách riêng biệt, họ sẽ hành xử trong các tình huống tình yêu - cuộc sống như thế nào?\n\n\nMột \nSong Tử\n \nluôn phải đắn đo giữa hai chàng trai mình đều yêu, một \nBảo Bình\n đứng trước Bàn tay khỉ với 3 điều ước oan nghiệt, một nàng tiên \nBạch Dương\n dùng sinh mạng hy sinh cho tình yêu của mình trên đảo Đào Hoa, một \nCự Giải \nchân chất ở xứ dừa Bến Tre, một\n Thiên Bình\n thức trắng trong đêm đầy nước mắt, một \nSư Tử\n điềm tĩnh trong những buổi trà chiều, một ca sĩ \nKim Ngưu \nđầy nghị lực, một cô vợ \nXử Nữ\n lém lỉnh, một Song Ngư mơ mộng khó hiểu và chuyện gì sẽ đến khi Ma Kết xuyên không trở về quá khứ?...\n\n\n12 truyện ngắn trong \n12 Cách Yêu\n là những cốt truyện độc đáo, ly kỳ được nhào nặn tài tình bởi cây bút “vạn vạn bản” \nHamlet Trương \nchắc chắn sẽ khiến bạn không dứt mắt ra khỏi tác phẩm này. \n12 Cách Yêu\n được sáng tác trong ròng rã 3 năm và cũng là cuốn Truyện ngắn đầu tay của \nHamlet Trương\n sau những thành công ở thể lọai Tản văn.\n\n\n\n\nTrích đoạn\n\n\nNhững ngày còn quen em, anh có lừa dối em lần nào không? – Không! – Làm sao để em tin điều đó? – Người đàn ông chân chính sẽ không bao giờ lừa dối người đàn bà mà anh ta kính trọng. \n(Thiên Bình không ngủ)\n\n\nBạch Dương dự định hỏi xin thuốc giải cho chính cô, nhưng cô chợt ngừng lại vì… sĩ diện! Thật ra chuyện một tiên nữ mà bất cẩn đến nỗi trúng độc hoa Tình thì thực sự rất mất mặt, cô sẽ trở thành trò cười của mọi người mãi mãi về sau. Đối với Bạch Dương, sĩ diện là quan trọng nhất! \n(Bạch Dương trên đảo Đào Hoa)\n\n\nTôi cầm trên tay tấm bưu thiếp của Nhân Mã, tưởng tượng ra được nét mặt trẻ con và cái điệu bộ vừa đi từng nhịp nhanh vừa mở hết mắt, hết tai để nghe tiếng thiên nhiên gọi. Tôi thấy hạnh phúc mình trong hạnh phúc của anh, dù chúng tôi đã mấy tháng trời không thấy mặt nhau… \n(Những tấm bưu thiếp của Nhân Mã)', NULL, 0, 135, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (19, '1987+: 30 Chưa Phải Là Tết', 'Đang cập nhật', 14, 16, 2024, 'nan', 300.00, 241, 'Bìa mềm', 85000.00, '1987+: 30 Chưa Phải Là Tết\n\n\nTiếp nối những câu chuyện của tuổi 30, \n1987+: 30 Chưa Phải Là Tết\n có thể coi là tập hai của cuốn “1987”. Nếu như tập đầu tiên mang màu sắc trong trẻo, hồn nhiên đi theo quãng thời gian 30 năm từ ấu thơ đến trưởng thành của thế hệ 1987 thì trong cuốn sách mới sẽ là những câu chuyện, suy nghĩ mang tính thời cuộc và cả những dự án dành cho cột mốc “tam thập nhi lập”. Lần này, với nhóm tác giả mới hoàn toàn, trong đó có cả những nhân vật sinh năm 1988 – những người sẽ bước qua cột mốc tuổi 30 trong năm 2018.\n\n\nKhác với hành trình thời gian 30 năm của cuốn đầu, \n1987+: 30 Chưa Phải Là Tết\n sẽ là những câu chuyện về tuổi 30, về những suy tư, trăn trở khi đã “tam thập nhi lập”. Đó là Trần Đặng Đăng Khoa, chàng trai phượt thủ quyết định kỷ niệm cột mốc tuổi 30 bằng việc lái xe máy đi du lịch vòng quanh thế giới. Đó là Hoa hậu Mai Phương Thúy sau ánh hào quang showbiz tưởng như khuynh đảo thông tin mạng xã hội đã khám phá bản thân mình ở lĩnh vực đầu tư tài chính. Đó là Uyên Linh, cô gái 10 năm trước vẫn còn đi kinh doanh quần áo thời sinh viên để rồi trở thành Thần tượng âm nhạc Việt Nam và đến nay là một trong những nữ ca sĩ hàng đầu. Đó là Luân, chàng trai từ bỏ giấc mơ Mỹ để lên Đà Lạt xây ngôi nhà có tên gọi “Thời thanh xuân” là nơi mà “người nói” và “người điếc” chung sống hạnh phúc. Đó cũng là Machi, cô gái Đinh Mão đã qua “hai lần đò” để rồi tìm thấy hạnh phúc nơi căn bếp bên chiếc tạp dề…\n\n\nTrải qua 30 năm, cuộc đời đã quật ngã họ nhiều lần, theo cách này hay cách khác. Nhưng tất cả đều đứng lên, làm chủ chính mình. Trước tuổi 30, họ dành tất cả thời gian để khám phá thế giới. Khi bước sang tuổi 30, vùng đất mà họ muốn khai phá nhất chính là bản thân mình.', NULL, 0, 125, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (20, '3 Người Trẻ Ở Quán Rượu Mang Tên Nghiệp Chướng', 'Đang cập nhật', 14, 16, 2024, 'nan', 300.00, 765, 'Bìa mềm', 42000.00, '3 Người Trẻ Ở Quán Rượu Mang Tên Nghiệp Chướng\n\n\nTôi vẫn cứ bị ám ảnh bởi cặp mắt của anh ta trên di ảnh. Tôi thấy nó ở khắp nơi. Nó ở trong gương. Nó ở trong bồn rửa mặt. Nó ở trong ly nước trà tôi uống. Nó ở trên bầu trời xanh xanh thẳm. Ở đâu nó cũng nhìn chằm chằm vào tôi. Giá như anh ta được phát hiện trầm cảm sớm hơn. Giá như cô gái ấy đừng tự tử. Giá như...\n\n\n \n\n\n(Trích Đôi mắt nhân gian)\n\n\n\n\n \n\n\n \n\n\n \n\n\nMục lục\n\n\n \n\n\n01.  Giấc mơ của con ngựa gỗ\n\n\n \n\n\n02.  Ba người trẻ ở quán rượu mang tên Nghiệp Chướng\n\n\n \n\n\n03.  Thảng thốt giữa đêm xuân\n\n\n \n\n\n04.  Judas - Kẻ phản chúa\n\n\n \n\n\n05.  Mắt phù dung\n\n\n \n\n\n06.  Mary và những cơn đói của thị dân\n\n\n \n\n\n07.  Dưới trời hoa nắng\n\n\n \n\n\n08.  Are you Korean!?\n\n\n \n\n\n09.  Hành trình của gió\n\n\n \n\n\n10.  Đôi mắt nhân gian\n\n\n \n\n\n11.  Tiếng vo ve của những con ong\n\n\n \n\n\n12.  Con trăn Miến Điện', NULL, 0, 150, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (21, '5678 Bước Chân Quanh Hồ Gươm', 'Đang cập nhật', 14, 16, 2024, 'nan', 300.00, 321, 'Bìa mềm', 79000.00, '“...Với diện tích 12ha, chu vi là 1.820m, bằng 1/3 hồ Tây, nhưng hồ Hoàn Kiếm đã chứng kiến những thăng trầm của Long Đỗ, Thăng Long, Đông Đô, Đông Quan, Đông Kinh, Bắc Thành và Hà Nội. Tôi có thể chắc chắn rằng, không một nơi nào trên đất Việt Nam, trong một khoảng không gian không lớn lại thấm đẫm lịch sử, huyền thoại như hồ Hoàn Kiếm...”.\n\n\n \n\n\nMở đầu cuốn sách \n5678 Bước Chân Quanh Hồ Gươm\n, tác giả đã “phi lộ” như thế trước khi dẫn dụ người đọc cùng đi hơn năm ngàn bước chân quanh Hồ Gươm, bắt đầu từ tượng Lý Thái Tổ, vị Vua có công sáng lập Thăng Long, lan man những chuyện quanh Hồ Hoàn Kiếm.\n\n\n \n\n\nĐiều dễ nhận thấy là Nguyễn Ngọc Tiến đã tạo cho mình một giọng kể chuyện vừa mực thước, vừa duyên dáng, hóm hỉnh, có sức lôi cuốn độc giả. Từ chuyện xa xưa ghi trong sử sách, những cứ liệu đã trở thành quen thuộc, bất ngờ là sự liên tưởng tới những sự kiện, những con người của ngày hôm nay. Ví như chuyện xây dựng tượng đài vua Lý Thái Tổ. Dĩ nhiên là có phần nói về thân thế, sự nghiệp của Lý Công Uẩn và sự kiện lịch sử dời đô từ Hoa Lư lên thành Đại La. Tới chuyện thành phố mở cuộc thi sáng tác mẫu tượng Lý Công Uẩn. Chuyện nghệ nhân Nguyễn Trọng Hạnh ở ý Yên, Nam Định được tín nhiệm giao trọng trách đúc tượng trong suốt 55 ngày đêm. Chuyện chọn vị trí đặt tượng ở vườn hoa Chí Linh, chuyện chính quyền thành phố làm lễ khánh thành công trình... Nhưng không chỉ “chằn chặn” có thế. Trong 14 trang tác giả còn “lan man” bao nhiêu là chuyện, nào là chuyện sự tích vườn hoa Chí Linh bây giờ, đi ngược lại lịch sử xa xưa, khu vực này là gì? Mỗi chuyện một “sự tích”, có sách, có chứng. Đọc khá lý thú.\n\n\n \n\n\nHoặc chuyện “Những gương mặt thị trưởng” thành phố cũng vậy. Thời Nguyễn Ánh, Tổng trấn Bắc thành đầu tiên là Nguyễn Văn Thành, thời Minh Mạng là tổng đốc Nguyễn Văn Hiếu, thời Tự Đức là Tuần phủ Trần Bích San tuổi trẻ tài cao. Tổng đốc Hoàng Diệu bất khuất không chịu hàng giặc, tuẫn tiết trong Võ Miếu... Đầu năm 1945, chính phủ Trần Trọng Kim bổ nhiệm bác sĩ Trần Văn Lai làm Thị trưởng Hà Nội. Cụ Lai là người khí phách kiên cường, một lòng ủng hộ kháng chiến. Tiếp quản Thủ đô năm 1954, bác sĩ Trần Duy Hưng được đích thân Bác Hồ bổ nhiệm làm Chủ tịch Uỷ ban Hành chính Hà Nội đã mời cụ Trần Văn Lai làm phó Chủ tịch. Tác giả cũng dành nhiều trang ngợi ca bác sĩ Trần Duy Hưng…\n\n\n \n\n\nVòng quanh Hồ Gươm hơn năm nghìn bước chân cùng Nguyễn Ngọc Tiến, nghe anh rủ rỉ kể những di tích văn hoá, lịch sử. Chuyện từ đền Báo Ân đến Bưu điện Hà Nội, về Đền Ngọc Sơn, chuyện cụ Rùa, từ Nhà hàng Goddard đến Bách hoá tổng hợp... Thú vị hơn khi nghe kể những chuyện về các nhân vật ven hồ, từ người may comple cho các chính khách, nhà sưu tập tranh chuyên nghiệp đầu tiên của Việt Nam, người Việt chơi đồ cổ đầu tiên ở Hà Nội… đến những thân phận bình dân thường có mặt nơi đây, như bà già xem bói, người bán nước chè, ông tẩm quất… đến những chuyện “một thời vang bóng” như xẩm Bờ Hồ, tàu điện, phở Thìn và những chuyện về phở, cải lương Hà Nội... Chuyện nào cũng đầy ắp chi tiết, chi tiết từ trong sách sử, từ “nhớ và ghi” qua lời người khác, đến những chuyện mà bản thân tác giả là nhân chứng. Những hồi ức, kỷ niệm thuở ấu thơ, thời sinh viên được tác giả đưa vào một cách ngọt ngào tăng thêm thi vị cho người đọc. Liên tưởng từ xa xưa đồng thời cập nhật những thông tin mới nhất. Chất tân văn báo chí thấm đẫm từng trang viết. Nhiều chuyện đời thường như bức tranh hoạt kê thú vị. Tất cả đều sống động, chân thực, đầy sắc thái biểu cảm.\n\n\n \n\n\nLê Huệ', NULL, 0, 145, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (22, '9 Nhớ 10 Thương 24 Giờ Nhảm Nhí', 'Đang cập nhật', 14, 16, 2024, 'nan', 300.00, 231, 'Bìa mềm', 150000.00, '“9 nhớ 10 thương 24 giờ nhảm nhí”\n của Hà Thủy Nguyên là một tập hợp những dòng viết không biết định nghĩa, nhưng đầy sức gợi, dẫn dắt độc giả vào mê cung của những cảm xúc, suy tưởng và triết lý. Đó là cuộc hành trình khám phá những cung bậc khác nhau của đời sống, từ những niềm say mê, khát vọng đến những nỗi buồn trầm lặng, sâu kín.\n\n\nCuốn sách chia thành ba phần: “9 nhớ” với những bài viết đầy chất thơ và chiêm nghiệm, “10 thương” phảng phất sự day dứt của kiếp người, và “24 giờ nhảm nhí” như một dòng chảy bất tận của những mảnh đời, tư duy và cảm xúc không ngừng nghỉ. Qua từng trang viết, tác giả Hà Thủy Nguyên khéo léo kết hợp các yếu tố văn học, triết học và nghệ thuật để tạo nên một không gian vừa gần gũi vừa huyền ảo, nơi những giá trị thường ngày được tái hiện với ánh nhìn đầy sáng tạo.\n  \n\n\nNhững câu chuyện, hình ảnh và cảm xúc trong sách như ánh trăng phản chiếu trên mặt nước, vừa rõ ràng lại vừa mờ ảo. Đọc \n“9 nhớ 10 thương 24 giờ nhảm nhí”\n bạn không chỉ khám phá chính bản thân mình mà còn nhìn thấy cuộc sống với những sắc thái đầy ý nghĩa. Đây không phải là một cuốn sách để hiểu, mà là để cảm và sống trong từng dòng chữ.', NULL, 0, 160, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (23, 'Nếu Biết Trăm Năm Là Hữu Hạn (Tái bản năm 2021)', 'Đang cập nhật', 14, 16, 2024, 'nan', 300.00, 0, 'Bìa mềm', 109000.00, '“Nếu biết trăm năm là hữu hạn, cớ gì ta không sống thật sâu…”\n\n\nCó đôi khi những bộn bề của cuộc sống cuốn ta đi như dòng nước hững hờ cuốn trôi chiếc lá. Cứ thế, ta vội vã làm, vội vã ăn, vội vã ngủ, vội vã yêu và vội vã… để sống! Chắc hẳn đã không ít lần mỗi chúng ta đều thốt lên “giá như…”\n\n\nNếu Biết Trăm Năm Là Hữu Hạn\n, đưa người đọc đến nhiều tầng của cung bậc cảm xúc, đến nhiều không gian tưởng chừng ta không thể quay về. Vừa hoài niệm, sâu sắc, vừa giản dị, chân thành, vừa quá khứ, hiện tại.\n\n\nNếu Biết Trăm Năm Là Hữu Hạn\n cứ thế cuốn ta đi một cách nhẹ nhàng và đầy sâu lắng… Với tập hợp 40 truyện ngắn, chắc hẳn đâu đó xung quanh những câu chuyện ấy, ta sẽ vô tình bắt gặp chính ta. \nNếu Biết Trăm Năm Là Hữu Hạn\n là một quyển sách dành cho nhiều người.\n\n\n“Người ta gọi tuổi mới lớn là “tuổi biết buồn”. “Biết buồn” tức là chạm ngõ cuộc đời rồi đó. Biết buồn tức là bắt đầu nhận ra sự hiện hữu của những khoảng trống trong tâm hồn. Biết buồn là khi nhận ra rằng có những lúc mình cảm thấy cô độc. Khi đó, hãy dành cho sự cô độc một khoảng riêng, hãy đóng khung sự cô đơn trong giới hạn của nó, như một căn phòng trống trong ngôi nhà tâm hồn. Mỗi lần vào căn phòng ấy, dù tự nguyện hay bị xô đẩy, thì bạn vẫn có thể điềm tĩnh khám phá bản thân trong sự tĩnh lặng. để rồi sau đó, bạn bình thản bước ra, khép cánh cửa lại và trở về với cuộc sống bề bộn thường ngày, vốn lắm nỗi buồn nhưng cũng không bao giờ thiếu niềm vui...” (Trích “Những khoảng trống không phải để lấp đầy”)', NULL, 0, 130, '2026-05-26 13:23:56', '2026-06-07 04:31:24', 1);
INSERT INTO `books` VALUES (24, 'ADN Tình Yêu', 'Đang cập nhật', 14, 16, 2024, 'nan', 300.00, 0, 'Bìa mềm', 75000.00, 'ADN Tình Yêu\n\n\nVới hơn 200 trang sách và 73 tản văn cùng nhiều hình ảnh đẹp, tác giả nhà báo – nhiếp ảnh gia Đỗ Ngọc đã cho bạn đọc một góc nhìn khác về nửa thế giới còn lại – những người phụ nữ. Những chuyện chị cảm và viết tưởng như vặt vãnh và rất đàn bà ấy lại gợi cho người đọc những cảm xúc rất sâu, thậm chí là chảy nước mắt trước một dấu chấm câu lơ lửng. Những câu chuyện về đàn bà, và phần lớn là đàn bà như Vẻ đẹp đàn bà, Bến đàn bà, Đàn bà, đàn ông, Đàn bà đi chơi, Chuyện đàn bà, Đàn bà và xe hơi, Phụ nữ và bóng đá, Đàn bà liêu xiêu, Đàn bà thích chụp hình, Đàn bà nhẹ dạ...qua cái nhìn rất hóm hỉnh và đầy yêu thương, sẻ chia của Đỗ Ngọc, người đọc là đàn bà có lúc cười thả ga và cũng có lúc khóc vì thương, vì thấy có bóng dáng mình trong đó.\n\n\n“Nếu ví cuộc đời như một dòng sông, thì mỗi phụ nữ là một bến bờ bên dòng chảy êm đềm hay dữ dội của cuộc sống, với bao câu chuyện, nỗi niềm. Bến bờ cho những thương yêu neo đậu, để ngóng đợi, trở về và hy vọng. AND tình yêu là những gó khuất, chuyện vặt đàn bà, những lặng thầm trong dòng sông chảy trôi. Đọc để hiểu, sẻ chia và yâu thương hơn phụ nữ.\n\n\nNhìn, cảm và nghĩ từ cuộc sống. Cuốn sách này là món quà tôi dành tặng mình và những người phụ nữ thương yêu, nửa thế giới yếu mềm và mạnh mẽ” (Đỗ Ngọc)', NULL, 0, 120, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (25, '1 Thắng 9 Bại', 'Tadashi Yanai', 15, 2, 2024, 'nan', 300.00, 124, 'Bìa mềm', 102000.00, 'Nêu bật triết lý kinh doanh của Uniqlo, Uniqlo xem trọng điều gì để có thể phát triển từ một công ty may nhỏ lẻ thành tập đoàn sản xuất bán lẻ sánh ngang các doanh nghiệp lớn khác trên thế giới như hiện nay.\n\n\nCuốn sách cũng chỉ ra điểm yếu của các doanh nghiệp Nhật Bản thua trên thương trường thế giới vì đã không phân tích những nguyên nhân dẫn đến thất bại nhỏ. Ông Tadashi Yanai nhấn mạnh sự quan trọng của việc phân tích nguyên nhân thất bại, từ đó suy nghĩ thấu đáo cho chiến lược tiếp theo.\n  \n\n\nÔng cũng đề cập đến tỷ lệ 1 thắng 9 bại. Vấn đề quan trọng là phát hiện ra những nguy cơ thất bại ngay từ giai đoạn trứng nước để mau chóng loại bỏ hoặc điều chỉnh.', NULL, 0, 155, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (26, '10 Bước Cất Cánh Thương Hiệu', 'ThS. Đặng Thanh Vân.', 15, 16, 2024, 'nan', 300.00, 133, 'Bìa mềm', 499000.00, '10 bước xây dựng thương hiệu là cuốn sách đầu tiên và duy nhất trên thị trường về quy trình xây dựng thương hiệu viết riêng cho doanh nghiệp Việt Nam. Không chỉ là sách cẩm nang về thương hiệu mà còn là cuốn sách cầm tay chỉ việc, hướng dẫn thực hành về chiến lược.\n\n\nCó thể nói, xây dựng thương hiệu luôn là vấn đề rất khó khăn với doanh nghiệp ở nhiều giai đoạn phát triển. Vì vậy, việc biên tập cuốn sách theo hành trình từng bước “cầm tay chỉ việc”, hướng dẫn cách làm cùng một số ví dụ và biểu mẫu cụ thể, sẽ giúp Doanh nghiệp có được cẩm nang xây dựng thương hiệu rõ ràng, dễ áp dụng và đem lại thành công cho doanh nghiệp.\n  \n\n\nCuốn sách đúc kết mô hình Kim Cương gồm 6 giác cắt chính là Sứ mệnh, Tầm nhìn; Giá trị cốt lõi; Cá nhân hóa; Mô hình và Kiến trúc thương hiệu; Văn hóa thương hiệu; Lịch sử thương hiệu.\n  \n\n\nCUỐN SÁCH NÀY DÀNH CHO AI?\n\n\n\n\n- Người khởi nghiệp, doanh nhân Việt, nhà lãnh đạo doanh nghiệp - những người đang tâm huyết xây dựng những thương hiệu vì cộng đồng, vì sự thịnh vượng chung của dân tộc Việt Nam.\n  \n\n\n- Người làm về PR & Marketing\n  \n\n\n- Sinh viên, cá nhân quan tâm đến xây dựng thương hiệu\n  \n\n\nCUỐN SÁCH NÀY CÓ GÌ ĐẶC BIỆT?\n\n\n\n\n- Quy trình 10 bước xây dựng thương hiệu đúc kết từ kiến thức thương hiệu và quản trị của thế giới kết hợp kinh nghiệm tư vấn, đào tạo cho hàng ngàn doanh nghiệp Việt Nam trong 20 năm.\n  \n\n\n- Sở hữu quy trình và form biểu mẫu gói tư vấn chiến lược thương hiệu đang được ứng dụng hiệu quả trị giá hàng trăm triệu của Thanhs cho các doanh nghiệp Việt Nam.\n  \n\n\n- Cuốn sách “Cầm tay chỉ việc”, chi tiết, áp dụng thực tế, đầy đủ các khía cạnh cần phải hiểu rõ về thương hiệu và quá trình xây dựng thương hiệu từ 0 đến 1, từ 1 đến N....   \n\n\n- Hoàn thiện góc nhìn của bạn về thương hiệu. Giúp hiểu rõ vai trò của chiến lược thương hiệu trong quá trình xây dựng các cấp chiến lược và thực thi hiệu quả trong doanh nghiệp. Bạn sẽ biết làm thương hiệu có phải chỉ cần định vị, slogan hay bộ nhận diện hoành tráng hay không, năng lực cốt lõi liên quan gì...\n  \n\n\n- Tham khảo case study thực tế ứng dụng quy trình trong sách với doanh nghiêp của Việt Nam, dễ hiểu do cùng bối cảnh thị trường\n  \n\n\nThông tin tác giả\n\n\n\n\nThS. Đặng Thanh Vân\n - Chuyên gia tư vấn Chiến lược Thương hiệu\n  \n\n\n- Là sáng lập viên, Chủ tịch HĐQT Công ty CP Thương hiệu và Quản trị Thanhs từ năm 2000.   \n\n\n- Hơn 20 năm kinh nghiệm tư vấn và giảng dạy về chiến lược thương hiệu, chiến lược marketing và kinh doanh cho các doanh nghiệp Việt Nam\n  \n\n\n- Được cộng đồng doanh nghiệp và cộng đồng Marcom Việt Nam công nhận là chuyên gia hàng đầu về Thương hiệu Việt.', 3, 0, 135, '2026-05-26 13:23:56', '2026-05-26 13:51:26', 1);
INSERT INTO `books` VALUES (27, '10 Bước Thực Hành Trở Thành Chuyên Gia Thuyết Trình', 'Đang cập nhật', 15, 16, 2024, 'nan', 300.00, 325, 'Bìa mềm', 85000.00, 'Bạn có cảm thấy hồi hộp mỗi khi thuyết trình trước lớp, trước đồng nghiệp hay trước đám đông không? Hay bạn sợ mình sẽ mắc lỗi và trở thành trò cười cho khán giả? Đối với nhiều người, thuyết trình luôn là một trong những điều đáng sợ và thách thức nhất. Thế nhưng, bạn hoàn toàn có thể chinh phục nỗi sợ này nếu có sự chuẩn bị hợp lý và nắm vững các kỹ năng thuyết trình.\n\n\n10 Bước Thực Hành Trở Thành Chuyên Gia Thuyết Trình\n sẽ cung cấp cho bạn những phương pháp và hướng dẫn cụ thể cho từng giai đoạn của việc thuyết trình như: tìm hiểu về khán giả, phác thảo đề cương, sử dụng các công cụ trực quan,... Đi kèm mỗi giai đoạn là những ví dụ và bài tập hữu ích, giúp bạn tự đánh giá và cải thiện kỹ năng thuyết trình của mình. Ngoài ra, bạn cũng sẽ học được những kỹ thuật hiệu quả để vượt qua tâm lý sợ hãi, xây dựng sự tự tin và đem đến cho khán giả bài thuyết trình ấn tượng, đáng nhớ.', 3, 0, 140, '2026-05-26 13:23:56', '2026-05-26 13:51:28', 1);
INSERT INTO `books` VALUES (28, '10 Chiến Lược Định Vị Thương Hiệu Cá Nhân Trong Thời Đại Số', 'Catherine Kaputa.', 15, 2, 2024, 'nan', 300.00, 111, 'Bìa mềm', 140000.00, 'Đối tượng: \n\n\nSách giống như tài liệu nhập môn cho việc xây dựng thương hiệu bản thân nơi công sở, rất thiết thực cho đối tượng là người đi làm, nhân viên văn phòng, công sở và rộng hơn là người muốn xây dựng thương hiệu bản thân để thành công trong cuộc sống.\n\n\nTóm tắt:\n \n\n\nPhần 1: Giới thiệu các thực tế mới trong môi trường công sở hiện đại hậu đại dịch. Các nguyên tắc chung khi xây dựng thương hiệu cá nhân: hiểu bản thân, trung thực, rõ ràng, tập trung vào giá trị có thể mang lại cho công ty.\n  \n\n\nPhần 2: 10 chiến lược định vị thương hiệu bản thân hàng đầu (định vị theo hình mẫu như Nhà lãnh đạo, Kỹ sư, hoặc theo Thị trường, theo Di sản, vân vân), đi kèm các ví dụ và nghiên cứu trường hợp.\n  \n\n\nPhần 3: Bổ sung các yếu tố gây ấn tượng cho thương hiệu cá nhân: bản sắc trực quan (ngoại hình, sự hiện diện, phong cách, quần áo, kiểu tóc, phối màu), bản sắc ngôn từ (tên gọi, câu chuyện, quan điểm, giọng nói), tiếp thị thương hiệu bản thân, và tương tác cảm xúc với thị trường mục tiêu.\n\n\nNhững lời khen tặng:\n\n\n\n\n“Cách thiết lập thương hiệu của Catherine Kaputa – vừa thể hiện được bản sắc cá nhân, vừa làm nổi bật được thế mạnh chuyên môn, đã khiến Tôi là ai trở thành một cuốn sách phải đọc trong thời đại công việc mới”. – Daniel H. Pink, tác giả The Power of Regret, thuộc danh sách bán chạy của New York Times.\n  \n\n\n“Kaputa nói rất đúng: hãy sửa đổi bản thân trước rồi hẵng nghĩ tới chuyện sửa đổi thế giới”. – Al Ries, tác giả cuốn Định vị, thành viên Đại sảnh Danh vọng Marketing.\n\n\n\nThông tin tác giả\n\n\nCathering Kaputa\n là người dẫn dắt chiến dịch “I Love NY”, là một chiến lược gia thương hiệu và nhà diễn giả thành công. Tác giả của các tựa sách đoạt giải thưởng You Are a Brand! và Breakthrough Branding.', NULL, 0, 145, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (29, '100 Quy Luật Bất Biến Để Thành Công Trong Kinh Doanh (Tái bản năm 2022)', 'Brian Tracy', 15, 2, 2024, 'nan', 300.00, 654, 'Bìa mềm', 110000.00, 'Bất kỳ quy luật nào trong cuốn sách này cũng có thể giúp tiết kiệm thời gian đáng kể cũng như giúp ta nhận ra toàn bộ khả năng tiềm ẩn của mình. Những quy luật này cũng giống như những quy luật của vật lý, toán học, cơ khí hay điện tử. Chúng đã được thử nghiệm qua thời gian, được chứng minh và áp dụng vào thực tế. Cuốn sách không đề cập đến sức khỏe, gia đình, tình yêu, sự thăng trầm của số mệnh hay bất kỳ yếu tố nào tạo nên hạnh phúc và sự thỏa mãn cá nhân, mà hoàn toàn chỉ đề cập đến những quy luật còn mãi với thời gian để thành công trong kinh doanh.\n\n\nKhi đọc cuốn sách này, hãy dành ít phút cho mỗi quy luật và đánh giá một cách trung thực cách hành xử cũng như thái độ của bạn đối với quy luật đó. Sự hiểu biết sâu sắc hay một ý tưởng mới mà trước đây ta chưa nhận ra có thể giúp chuyển hướng cuộc đời mình. Và điều thiết yếu là phải tuân thủ chúng một cách nhất quán để kết quả đạt được là tối ưu.\n\n\nKhi áp dụng hài hòa \n100 Quy luật Bất biến để Thành công trong Kinh doanh\n, chắc chắn bạn sẽ gặt hái được kết quả rõ rệt so với những ai không áp dụng. Bạn sẽ được tận hưởng cảm giác thành công và hài lòng mà trước đây bạn chưa từng dám nghĩ đến. Và bạn sẽ đạt được nhiều hơn mà chỉ mất vài tháng hoặc vài năm trong khi rất nhiều người khác phải mất cả cuộc đời!', NULL, 0, 150, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (30, '101 Lời Khuyên Tài Chính Cá Nhân Từ Thái Phạm', 'Đang cập nhật', 15, 16, 2024, 'nan', 300.00, 111, 'Bìa mềm', 299000.00, 'Nếu như bạn là người thực sự quan tâm đến túi tiền của mình;(Vì thiếu đi chữ “thực sự” có nghĩa là YOLO tình hình tài chính của mình, “sao cũng được” có tiền tiêu là được, là lẩn tránh những con số mà không biết tiền của mình đang chảy về đâu, là hào hứng với kế hoạch đầu tư chớp nhoáng nhưng sớm từ bỏ vì thua lỗ không rõ nguyên nhân,…)\n\n\nNếu như điều bạn muốn không chỉ là kiếm được nhiều tiền hơn mà là làm cách nào để số tiền ấy bền vững theo thời gian;\n\n\nNếu như bạn nghĩ làm giàu và kiếm được bộn tiền là công việc cần thời gian dài để tâm đến\n\n\nDù cho bạn có “chân ướt chân ráo” đến với thế giới tài chính cá nhân nói chung và đầu tư nói riêng đi nữa;\n\n\nThì cuốn sách “101 lời khuyên về tài chính cá nhân từ Thái Phạm” – một cẩm nang giúp bạn từng bước xây dựng tương lai tài chính thịnh vượng của bản thân và gia đình một cách bền vững – là cuốn sách dành cho bạn.\n\n\nNhư Lão Tử nói: “Hành trình vạn dặm bắt đầu từ một bước chân”, hy vọng cuốn sách “101 lời khuyên về tài chính cá nhân từ Thái Phạm”, với những kiến thức cơ bản và dễ hiểu sẽ đồng hành cùng bạn ở những bước đầu tiên trên hành trình xây dựng đời sống tài chính cá nhân thịnh vượng.\n\n\nThể hiện ngay trong chính tiêu đề của cuốn sách, “101 lời khuyên về tài chính cá nhân từ Thái Phạm” bao gồm 101 lời khuyên của Thái Phạm được phân bổ trong 7 chương sách, đi từ mở tư duy để bạn có lối tiếp cận đồng tiền như một người giàu, giúp bạn tháo dỡ được những nghi ngại của bản thân khi làm việc với những con số, hiểu được dòng chảy tiền bạc trong đời sống của bạn, cho đến chào đón những ý tưởng mới để đầu tư len lỏi và chuyển động cùng bạn, ngoài ra còn có cả chủ đề tiền bạc trong hôn nhân và cuộc sống. Con số 101 cũng mang ý nghĩa cung cấp những kiến thức nền tảng, “a bờ cờ” nhất, để dù độc giả không có kiến thức nền về kinh tế, tài chính đi chăng nữa, vẫn có thể tự tin để hiểu và ứng dụng được.\n\n\nTự do tài chính không có nghĩa là bạn có thể buông bỏ trách nhiệm với đồng tiền của mình. Trái lại, kiểm soát tốt tài chính là thành quả của sự chăm chỉ, nghiên cứu, học hỏi liên tục và thời gian. Hãy bắt đầu hành trình học tập, tích lũy và xây dựng tài chính thật vững chắc.\n\n\nQuyển sách này sẽ phù hợp với ai?\n\n\nNhững người bắt đầu nghiêm túc với túi tiền của mình, muốn trở nên tự tin hơn trong kế hoạch tiết kiệm, chi tiêu và phân bổ tiền của mình\n\n\nNhững người “chân ướt chân ráo” đến với thế giới đầu tư và cần một tấm bản đồ đơn giản, dễ hiểu để dẫn đường\n\n\nNhững người yêu mến Thái Phạm và muốn tìm kiếm những lời khuyên thông thái về tài chính cá nhân nói chung và đầu tư nói riêng\n\n\nThông tin tác giả\n\n\nAnh Thái Phạm\n sở hữu 15 năm kinh nghiệm trong việc xây dựng thương hiệu, marketing và phát triển kinh doanh; hơn 17 năm kinh nghiệm đầu tư và quản lý quỹ hiệu quả tại thị trường chứng khoán Việt Nam.\n\n\nHiện anh là doanh nhân, life coach, nhà đầu tư, người sáng lập cộng đồng đầu tư tài chính và thịnh vượng Happy Live – công ty chuyên về đầu tư, đào tạo & huấn luyện về đầu tư và kiến tạo xây dựng doanh nghiệp.\n\n\n“101 lời khuyên về tài chính cá nhân” là tác phẩm thứ hai của anh Thái Phạm sau cuốn sách đầu tay “Thiết kế cuộc đời thịnh vượng” – một hướng dẫn chi tiết về cách xây dựng cuộc đời đáng mơ ước cho người trẻ và cả những người không còn trẻ. Anh cũng là biên dịch, dịch giả của khá nhiều cuốn sách về đầu tư, kinh doanh bán chạy như: Ngày đòi nợ, Làm giàu từ chứng khoán, Marketing giỏi phải kiếm được tiền, Hệ thống bán hàng đỉnh cao,…\n\n\nNgoài ra, anh còn nổi tiếng với vai trò Youtuber về chủ đề đầu tư, kinh doanh và phát triển bản thân với trên 800.000 lượt đăng ký ở kênh Youtube Thai Pham Channel.', NULL, 0, 130, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (31, '101 Tình Huống Nhân Sự Nan Giải (Tái bản năm 2023)', 'Đang cập nhật', 15, 16, 2024, 'nan', 300.00, 767, 'Bìa mềm', 199000.00, 'Có rất nhiều chủ đề mà các nhà lãnh đạo không thể đối thoại thoải mái với nhân viên, chẳng hạn như: thời trang, việc đi làm muộn, các vấn đề về giao tiếp và hiệu quả công việc. Cuốn sách \n101 Tình Huống Nhân Sự Nan Giải\n sẽ mang đến cho bạn những hướng dẫn cụ thể, những cuộc hội thoại trong thực tế nhằm giúp bạn có thể đối thoại trực tiếp với nhân viên, giảm bớt sự khó khăn của vấn đề này.\n\n\nCuốn sách với hàng loạt các giải pháp hữu hiệu này sẽ hướng dẫn bạn cách thức giải quyết toàn bộ những rắc rối - và thậm chí là cả những vấn đề nghiêm trọng nhất - của nhân viên. Từ đó giúp nhân viên làm việc hiệu quả hơn, mang lại nhiều thành công hơn cho công ty. Cuốn sách đồng thời cũng sẽ giúp bạn giao tiếp với nhân viên bằng sự tôn trọng, và hiểu được rằng trong giao tiếp, điều quan trọng không phải chỉ là nói gì mà còn là nói như thế nào. Cuốn cẩm nang hữu hiệu này sẽ mang đến cho bạn những kỹ thuật hàng đầu thế giới về cách thức quản lý nhân sự để bảo vệ bạn và chính doanh nghiệp của bạn - thông qua việc tối đa hóa được tiềm năng của nhân viên.', NULL, 0, 125, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (32, '11 Lời Khuyên Dành Cho Thế Hệ Trẻ Của Bill Gates (Tái bản năm 2023)', 'Đang cập nhật', 15, 16, 2024, 'nan', 300.00, 222, 'Bìa mềm', 80000.00, 'Quyển sách này là những bài học kinh nghiệm được Bill Gates đúc kết từ những kinh nghiệm của chính bản thân. Ông chỉ ra cho những bạn trẻ cách để tự hoàn thiện bản thân, để đối mặt với cuộc sống, để trở thành người thành đạt trong cuộc sống. Từ những bài học đó, họ sẽ tìm ra con đường đi vững chắc cho riêng mình, vượt qua những khó khăn trở ngại để từng bước tiến đến thành công.\n\n\nĐi lên từ bàn tay trắng, năm 20 tuổi, Bill Gates bắt đầu sự nghiệp của mình trong ngành công nghệ phần mềm. Năm 31 tuổi ông trở thành nhà tỷ phú trẻ nhất trong lịch sử (kỷ lục này về sau đã bị phá), năm 37 tuổi trở thành người giàu nhất nước Mỹ, đồng thời nhận được giải thưởng khoa học kỹ thuật quốc gia; năm 39 tuổi trở thành người giàu nhất thế giới. Sau khi có mặt trên thị trường cổ phiếu, Microsoft đã trở thành công ty có giá trị cao nhất trên thị trường toàn cầu; lợi nhuận thu được mỗi năm vượt qua tổng số lợi nhuận của 49 công ty phần mềm trong số 50 công ty phần mềm trên thế giới. Bill Gates đã trở thành đối tượng khiến mọi người trên thế giới, đặc biệt là tầng lớp thanh thiếu niên, kính nể và ngưỡng mộ. Bill Gates có thể thu hút được sự quan tâm của mọi người như vậy, nguyên nhân không chỉ nằm ở số tài sản của ông.\n  \n\n\nCó một câu nói kinh điển: “Rất nhiều người nghĩ rằng cuộc sống được tạo ra từ sự ngẫu nhiên và vận may. Thực ra không phải vậy, nó được tạo ra từ những quy luật và nguyên tắc”. Quy luật là nội hàm bản chất của sự vật, là nguyên tắc vàng cho sự thành bại hưng vong của sự vật. Cuốn sách \n11 Lời Khuyên Dành Cho Thế Hệ Trẻ Của Bill Gates \n là những kinh nghiệm thành công và trí tuệ mà Bill Gates đã tổng kết được trong cuộc đời ông từ khi còn nhỏ cho tới lúc trưởng thành. Những lời khuyên chỉ cho lớp trẻ cách sống, cách đối mặt với cuộc sống, cách hướng đến con đường thành công. Chúng ta cần thấy rằng, chỉ có chủ động khai thác, nắm bắt những nguyên tắc này mới có thể tìm ra được điểm tương thông giữa những người bình thường và những người vĩ đại, tìm ra con đường đáng tin cậy nhất để đi từ cái bình thường đến cái vĩ đại; từ đó vượt qua khó khăn, trở ngại để từng bước tiếp cận thành công, hoàn thành sự nghiệp lớn.', NULL, 0, 160, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (33, '12 Nguyên Tắc Quản Trị Kinh Doanh Của Inamori', 'Đang cập nhật', 15, 16, 2024, 'nan', 300.00, 111, 'Bìa mềm', 110000.00, 'Những sự vật, hiện tượng trong đời sống thoạt nhìn có vẻ phức tạp, nhưng nếu có thể làm sáng tỏ nguyên tắc của chúng thì sẽ thấy chúng rất rõ ràng, đơn giản. Với suy nghĩ “làm sao để quản trị công ty suôn sẻ?”, tôi đã tóm tắt thật dễ hiểu những nguyên tắc quản trị dựa trên kinh nghiệm của chính mình thành sách \n12 Nguyên Tắc Quản Trị Kinh Doanh Của Inamori\n.\n\n\nChúng ta thường có khuynh hướng cho rằng quản trị là một lĩnh vực khó và rối rắm với những yếu tố phức tạp. Có thể do xuất thân là dân kỹ thuật nên tôi có thói quen quay về bản chất của sự vật để suy ngẫm. Trên thực tế, trong nghiên cứu và phát triển, việc đơn giản hóa các hiện tượng phức tạp rất quan trọng. Tôi cho rằng, nếu chú tâm để ý bản chất của sự vật thì quản trị thật ra rất đơn giản, chỉ cần lĩnh hội được nguyên tắc của nó, ai cũng có thể lèo lái được con thuyền kinh doanh.   \n\n\n12 Nguyên Tắc Quản Trị Kinh Doanh Của Inamori\n đã ra đời để những người chưa từng học gì về quản trị như thế hiểu điều quan trọng nhất trong quản trị, để tiến hành quản trị. Chỉ cần tuân thủ 12 nguyên tắc quản trị này, chắc chắn công ty và doanh nghiệp sẽ thành công.\n  \n\n\nDo \n12 Nguyên Tắc Quản Trị Kinh Doanh Của Inamori\n được viết bằng những lời cực kỳ ngắn gọn và dễ hiểu nên hẳn sẽ có người cho rằng: “Liệu có thể quản trị chỉ bằng vài điều này thôi sao?”\n  \n\n\nNhưng 12 nguyên tắc quản trị này đã phát huy sức mạnh tuyệt vời không chỉ trong quản trị Kyocera và KDDI, mà cả trong việc tái thiết Hãng Hàng không Nhật Bản (JAL). Thật ra, chủ đề đầu tiên mà tôi giảng giải cho các nhà quản lý trong công cuộc cải cách được tiến hành để tái thiết JAL là “12 nguyên tắc quản trị”. Nhờ các nhà quản lý của JAL hiểu được 12 nguyên tắc này mà họ cởi bỏ được thái độ quan liêu trước đó và tích lũy được ý thức, cách nghĩ phù hợp với người cán bộ quản lý. Nhờ đó mà lợi nhuận của JAL đã được cải thiện rõ rệt.\n  \n\n\nNhư tác phẩm Luận ngữ của Khổng Tử, trong đó môn sinh của ông ghi chép lại những câu hỏi và câu trả lời giữa họ; ở phương Đông, trong những từ ngữ cô đọng lại thường chứa chân lý và hàm ý sâu xa của sự vật. Những lời lẽ ngắn gọn được truyền tụng vượt không gian và thời gian. Trong Luận ngữ, tinh thần “nhân nghĩa” được đề cập xuyên suốt.\n  \n\n\n“Điều gì là đúng đắn với tư cách con người?” – \n12 Nguyên Tắc Quản Trị Kinh Doanh Của Inamori\n dựa trên tiêu chuẩn đánh giá này chắc chắn áp dụng được trong mọi lĩnh vực, vượt qua mọi khác biệt về ngành nghề, quy mô doanh nghiệp, biên giới quốc gia, khác biệt văn hóa và ngôn ngữ v.v.\n  \n\n\nTừ các doanh nghiệp lớn như Kyocera, KDDI hay JAL v.v. cho đến các doanh nghiệp vừa và nhỏ như doanh nghiệp của các học viên của Học viện Seiwajyuku, \n12 Nguyên Tắc Quản Trị Kinh Doanh Của Inamori\n đã được chứng minh về tính hữu hiệu trong thực tiễn ở các loại hình kinh doanh khác nhau. Tôi rất mong quý vị độc giả tin và hiểu sức mạnh tuyệt vời đó để mà thực hành.', NULL, 0, 155, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (34, '(KSD-HẾT)NGHỆ THUẬT TƯ DUY CHIẾN LƯỢC', 'Đang cập nhật', 15, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 199000.00, 'Tác giả:\nAvinash K Dixit, Barry J Nalebuff\nHình thức bìa:\nBìa Mềm', NULL, 0, 135, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (35, 'Sự Thật Tâm Lý Về OCD', 'Lý Quyên Quyên', 16, 15, 2026, '14.5 x 20.5 x 1.6', 300.00, 320, 'Bìa mềm', 139000.00, 'Sự Thật Tâm Lý Về OCD\nMọi chuyện phải được thực hiện đúng theo từng bước, chỉ cần xảy ra bất cứ điều gì ngoài ý muốn, tôi sẽ trở nên mất kiểm soát.\nVi khuẩn có mặt ở khắp mọi nơi, vì thế tôi phải rửa tay liên tục, hàng chục lần một ngày vẫn chưa thấy đủ. \nRõ ràng là anh chàng này không túng thiếu gì mà cứ thích vào trộm vài món đồ rẻ tiền trong siêu thị.\nBạn đã bao giờ gặp một người nghiện nói dối chưa? Họ không nói dối để lừa gạt hay trục lợi từ bạn, mà chỉ để thỏa mãn nhu cầu tâm lý của chính mình. Bởi lẽ, họ đang sống trong thế giới được thêu dệt nên từ những lời nói dối ấy.\nThế giới nội tâm của con người vốn vô cùng phức tạp, đã có mặt tươi sáng thì cũng có những góc tối mà ánh sáng chẳng thể nào chiếu rọi. Tâm lý con người có thể bị bóp méo và mất cân bằng do vô vàn các yếu tố khác nhau, còn những hành vi lập dị muôn hình vạn trạng chính là biểu hiện của sự mất cân bằng trong thế giới nội tâm ấy.\nCuốn sách này sẽ khắc họa chứng rối loạn ám ảnh cưỡng chế (OCD) khiến cho bản thân người mắc bệnh lẫn những người xung quanh đau khổ tột cùng, với các dạng tâm lý bất thường như hội chứng ăn cắp vặt, chứng thị dâm, chứng nghiện nói dối, chứng phô dâm, tâm lý ái kỷ cực đoan, tâm lý nổi loạn thích chống đối người khác, và cả những hành vi kỳ quặc chịu sự chi phối của cảm xúc tiêu cực v.v… Với nền tảng kiến thức tâm lý học chuyên sâu, tác giả Lý Quyên Quyên sẽ đưa chúng ta đi khám phá nguồn gốc tâm lý đằng sau những hành vi “lập dị” này.', 3, 1, 139, '2026-05-26 13:23:56', '2026-05-30 14:58:06', 1);
INSERT INTO `books` VALUES (36, 'Muôn Điệu Âm Thanh, Muôn Cách Chữa Lành', 'Jonathan Goldman', 16, 9, 2026, '13 x 20 x 1', 300.00, 208, 'Bìa mềm', 99000.00, 'Muôn Điệu Âm Thanh, Muôn Cách Chữa Lành\nNhận thức về thế giới cũng như định nghĩa về thực tại của chúng ta đều xuất phát từ các giác quan, trong đó có thính giác. Thính giác là giác quan đầu tiên hoạt động ở con người, từ trước cả khi ta chào đời, nó cũng là giác quan cuối cùng rời bỏ khi chúng ta ra đi. Chính sự đồng hành xuyên suốt của đôi tai đã mở ra một cánh cửa mới cho y học hiện đại - cánh cửa dẫn tới sự khỏe mạnh và bình an cho cả trái tim và trí óc của bạn.\n“Muôn điệu âm thanh, muôn cách chữa lành”\n là thành quả của hơn 25 năm tìm hiểu, nghiên cứu, giảng dạy và trải nghiệm trong lĩnh vực chữa lành bằng âm thanh của thạc sĩ - tác giả Jonathan Goldman. \nSách được chia thành 7 chương, tiết lộ 7 bí mật về chữa lành bằng âm thanh, giúp bạn sử dụng thông tin, bài tập, tri thức và kỹ thuật được giới thiệu để sống hạnh phúc và khỏe mạnh. Trong đó:\n- 4 chương đầu giải thích lý do âm thanh có khả năng chữa lành thông qua việc nghiên cứu tần số, hiện tượng cộng hưởng và cuốn hút, năng lượng cá nhân, luân xa…\n- 3 chương cuối mô tả cách âm thanh được sử dụng để chữa lành cơ thể vật lý và chuyển hóa tinh thần\nĐọc\n “Muôn điệu âm thanh, muôn cách chữa lành”\n, bạn sẽ nhận ra “vạn vật đều rung động” và chúng ta đang tự tạo ra âm thanh của riêng mình trong từng phút giây. Vậy nên, mọi âm thanh dù là nhỏ nhất, từ tiếng tủ lạnh chạy rì rì hoặc tiếng quạt quay vù vù đều đang “cộng hưởng” cùng nhịp đập cơ thể bạn, thấu hiểu nỗi đau của bạn, giúp bạn giải tỏa căng thẳng, vượt qua sang chấn và thổi bay muộn phiền âu lo. Còn thần kỳ hơn, tính hiệu quả của việc chữa lành bằng âm thanh có thể biểu hiện ngay lập tức thay vì triến triển dần qua một khoảng thời gian dài. \nHy vọng bạn có thể sử dụng cuốn sách này như một cẩm nang thiết thực về chữa lành bằng âm thanh, cởi mở đón nhận những điều kỳ diệu mà nó có thể mang lại. Bạn sẽ thấy rằng âm thanh có thể chữa lành và chuyển hóa, cải thiện sức khỏe thể chất và tinh thần, nâng cao ý thức, đồng thời đem đến sự cân bằng và hòa hợp cho cuộc sống thường nhật của bạn!', NULL, 0, 145, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (37, 'Khám Phá Bộ Não Kẻ Thái Nhân Cách', 'James Fallon', 16, 9, 2026, '13 x 20.5 x 1.7', 300.00, 347, 'Bìa mềm', 219000.00, 'Khám Phá Bộ Não Kẻ Thái Nhân Cách\n\"Khám Phá Bộ Não Kẻ Thái Nhân Cách\"\n là một công trình hiếm hoi kết hợp giữa tự truyện, khoa học thần kinh và nghiên cứu tâm lý lâm sàng – nơi tác giả, chính là nhà khoa học thần kinh James Fallon, phát hiện ra điều không ai ngờ tới: bộ não của ông mang đặc điểm sinh học tương đồng với những kẻ giết người hàng loạt mà ông từng nghiên cứu.\nKhởi nguồn từ một bản quét não, cuốn sách mở ra hành trình đầy kịch tính và tự vấn của một nhà khoa học buộc phải đối diện với chính mình – một người thành công, có gia đình yêu thương, chưa từng phạm tội, nhưng lại sở hữu bản đồ não điển hình của một kẻ thái nhân cách. Liệu bản chất sinh học có quyết định đạo đức và hành vi? Liệu một người có thể mang trong mình “gen của cái ác” nhưng vẫn sống lương thiện?\nSách được chia thành 10 chương, dẫn dắt người đọc từ khái niệm về “thái nhân cách”, phân tích bộ não của những kẻ sát nhân, yếu tố huyết thống, ảnh hưởng của môi trường sống đến những câu hỏi triết lý sâu sắc: \"Liệu có thể thay đổi một kẻ thái nhân cách không?\" hay \"Tại sao họ tồn tại?\". Những chương như “Bộ não của kẻ sát nhân”, “Huyết thống”, “Công khai” và “Tình yêu và những điều trừu tượng khác” không chỉ cung cấp kiến thức khoa học mà còn chất chứa sự giằng xé nội tâm rất người.\nĐiểm độc đáo của cuốn sách không nằm ở nỗi giật gân của phát hiện bản thân, mà ở cách James Fallon sử dụng trải nghiệm cá nhân để mở rộng câu hỏi về tự do ý chí, đạo đức và cấu trúc nhân cách. Ông không biện minh, không phòng thủ, mà khơi dậy những suy tư nền tảng về con người: chúng ta thực sự là ai – sản phẩm của bộ gene, hoàn cảnh sống, hay là một điều gì vượt lên cả hai?\nLối viết của Fallon kết hợp giữa giọng kể học thuật sắc sảo và sự chân thành, thẳng thắn khi phơi bày bản thân. Điều này làm cho sách không chỉ hấp dẫn với độc giả quan tâm tới thần kinh học, tâm lý học mà còn chạm đến người đọc phổ thông nhờ chất tự sự và chiều sâu nhân bản.\nCuốn sách này là một minh chứng mạnh mẽ cho việc khoa học không tách rời đời sống. Nó đặt ra những câu hỏi chưa có lời giải, nhưng cần thiết để hiểu về chính mình và thế giới – một thế giới nơi ranh giới giữa bình thường và lệch lạc, giữa đạo đức và bản năng, đôi khi chỉ cách nhau một nếp gấp trong não.\nThông tin tác giả\nJames Fallon\n là nhà khoa học thần kinh nổi tiếng người Mỹ, giáo sư tại Đại học California, Irvine, chuyên nghiên cứu về giải phẫu thần kinh, tâm lý học hành vi và các rối loạn não bộ. Với hơn 35 năm kinh nghiệm, ông từng là cố vấn cho Bộ Quốc phòng Hoa Kỳ và là người tiên phong trong việc ứng dụng công nghệ hình ảnh não bộ để hiểu sâu hơn về hành vi con người.\nJames Fallon đồng thời là tác giả của nhiều công trình nghiên cứu có ảnh hưởng trong lĩnh vực thần kinh học, đặc biệt về mối liên hệ giữa tổn thương não và hành vi phạm tội. Tuy nhiên, điều khiến tên tuổi ông trở nên đặc biệt không chỉ nằm ở những công bố học thuật mà ở chính trải nghiệm cá nhân: một nhà khoa học, trong quá trình nghiên cứu kẻ thái nhân cách, bất ngờ phát hiện bản thân sở hữu bộ não mang đầy đủ đặc điểm sinh học của một kẻ rối loạn nhân cách nặng.\nKhông né tránh, Fallon dùng chính câu chuyện của mình để chất vấn lại những giả định lâu đời trong khoa học và đạo đức. Ông là một hình mẫu đặc biệt của sự đối diện không khoan nhượng giữa tri thức và bản ngã – một nhà khoa học dám tự mổ xẻ chính mình để làm rõ bản chất con người.', NULL, 1, 150, '2026-05-26 13:23:56', '2026-06-01 10:53:13', 1);
INSERT INTO `books` VALUES (38, 'Giải Mã Tâm Trí Ác Nhân', 'Suruthi Bala, Hannah Maguire', 16, 14, 2026, '13 x 20.5 x 1.9', 300.00, 371, 'Bìa mềm', 219000.00, 'Giải Mã Tâm Trí Ác Nhân\n\"Giải Mã Tâm Trí Ác Nhân\"\n là một công trình điều tra – phân tích dựa trên nền tảng tâm lý học, xã hội học và khoa học thần kinh hiện đại. Cuốn sách dẫn người đọc bước vào thế giới đầy nghịch lý và phức tạp của những tội phạm tàn độc nhất – những kẻ không chỉ gây ám ảnh bởi hành vi, mà còn khiến người ta đặt câu hỏi về bản chất con người.\nTừ những vụ giết người hàng loạt, giáo phái cực đoan, đến những hành vi kiểm soát, thao túng trong các mối quan hệ cá nhân – cuốn sách không chỉ kể lại, mà còn mổ xẻ nguyên nhân sâu xa dẫn đến hành vi lệch lạc: là gen di truyền, tuổi thơ bị lạm dụng, sự kỳ thị giới tính, hay những cú sốc tâm lý không lời giải? Những yếu tố tưởng chừng độc lập như sinh học, môi trường nuôi dưỡng, hệ giá trị văn hóa – lại liên kết chặt chẽ trong từng lát cắt phân tích.\nĐiểm đặc biệt là lối tiếp cận phi tuyên truyền, phi định kiến. Các tác giả – vốn là hai podcaster nổi tiếng của RedHanded – không cố gắng tô vẽ hung thủ thành “quái vật” hay đơn giản hóa động cơ tội ác. Họ nhìn nhận kẻ giết người như một sản phẩm đầy mâu thuẫn của xã hội và quá trình phát triển cá nhân. Chính cách đặt câu hỏi “Vì sao một người lại trở thành ác nhân?” đã giúp cuốn sách vượt qua giới hạn của thể loại “true crime”, để trở thành một tài liệu nhân học – xã hội học sắc sảo.\nNội dung được chia thành 8 chương theo từng yếu tố tác động đến hành vi tội phạm, như: di truyền học, ký ức thời thơ ấu, tổn thương tâm lý, kỳ thị giới, giáo phái, quan hệ cá nhân độc hại, niềm tin mù quáng và cả tình dục. Mỗi chương là một hành trình đi vào chiều sâu nhận thức, để lý giải động cơ giết người không chỉ từ những gì họ làm, mà từ cách họ được hình thành.\n\"Giải Mã Tâm Trí Ác Nhân\"\n là lời nhắc tỉnh táo rằng: tội ác không bỗng nhiên xuất hiện. Chúng là hệ quả của những chuỗi nguyên nhân chồng chéo – nơi mà “ác” và “người” đôi khi chỉ cách nhau một khoảng nuôi dưỡng, một quyết định, hay một sang chấn không được chữa lành.\nCuốn sách phù hợp với độc giả yêu thích phân tích hành vi, tâm lý tội phạm, hoặc những ai đang tìm kiếm góc nhìn mới mẻ về bản chất con người trong thời đại bất an – nơi mà sự ác không còn chỉ là vấn đề đạo đức, mà là bài toán cần giải bằng tư duy liên ngành.\nThông tin tác giả\nSuruthi Bala\n và \nHannah Maguire\n là hai nhà sáng lập podcast RedHanded – một trong những podcast về tội phạm có thật được yêu thích nhất tại Anh, với hàng triệu lượt nghe trên toàn cầu. Dù không xuất thân từ ngành luật hay tâm lý học, họ chinh phục độc giả bằng cách tiếp cận thông minh, sắc bén và đầy nhân tính.\nVới vốn kiến thức liên ngành và khả năng kể chuyện hấp dẫn, hai tác giả đã tạo nên một cuốn sách không chỉ “kể lại tội ác”, mà còn giúp độc giả suy ngẫm về cấu trúc xã hội tạo ra cái ác.', NULL, 0, 160, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (39, 'Kẻ Ái Kỷ', 'PHD JOSEPH BURGO', 16, 8, 2026, '20.5 x 13 x 2.4 cm', 300.00, 493, 'Bìa mềm', 179000.00, 'Kẻ Ái Kỷ\n \nKẺ ÁI KỶ (The Narcissist You Know) là cuốn sách tâm lý học gay cấn, hấp dẫn và đầy hồi hộp của Joseph Burgo - nhà tâm lý trị liệu lâm sàng người Mỹ với hơn 30 năm kinh nghiệm làm việc cùng các rối loạn nhân cách và cảm xúc phức tạp. Không viết theo lối học thuật khô khan, Burgo kể những câu chuyện rất thật, rất gần, khiến người đọc vừa tò mò vừa rùng mình nhận ra hình ảnh quen thuộc quanh mình.\nCuốn sách tập trung bóc tách chân dung kẻ ái kỷ - những con người tưởng như tự tin, cuốn hút nhưng ẩn sau đó là sự mong manh, xấu hổ và nhu cầu kiểm soát người khác. Điều khiến Kẻ ái kỷ trở nên hồi hộp nằm ở quá trình nhận diện: từng hành vi thao túng tinh vi, từng lời nói gây tổn thương được phân tích sắc bén, khiến người đọc liên tục tự hỏi: “Mình đã từng gặp người như thế chưa?”\nJoseph Burgo không chỉ giải thích bản chất của ái kỷ mà còn giúp người đọc hiểu vì sao họ gây đau khổ cho người khác và cho chính bản thân mình. Cuốn sách vừa thú vị, vừa giàu cảm xúc, đồng thời mang tính cảnh báo mạnh mẽ.', NULL, 0, 120, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (40, 'Trọn Vẹn Từng Giác Quan', 'Norman Farb & Zindel Segal', 16, 2, 2026, '14 x 20 x 1.6', 300.00, 328, 'Bìa mềm', 145000.00, 'Trọn Vẹn Từng Giác Quan\nCho dù chúng ta đang vật lộn với một vấn đề, một thói quen xấu hay cuộc sống nói chung, chúng ta thường nghĩ rằng mình cần phải kiên cường bằng cách \"chịu đựng\" hoặc \"cố gắng nhiều hơn\". Nhưng khi làm vậy, bộ não của chúng ta lại tăng cường các mô thức suy nghĩ đã khiến chúng ta mắc kẹt ngay từ đầu - ngay cả khi chúng rõ ràng không còn hiệu quả với chúng ta. Làm thế nào để thay đổi cuộc sống khi những công cụ bạn từng dựa vào bắt đầu thất bại? May mắn thay, khoa học về cảm giác cung cấp chìa khóa giúp chúng ta thoát ra được.\nTrong cuốn sách \n“Trọn vẹn từng giác quan”\n, nhà thần kinh học Norman Farb và nhà tâm lý lâm sàng Zindel Segal giải thích rằng bộ não có hai mạng lưới: mạng lưới giải quyết vấn đề nhanh chóng (thói quen) và mạng lưới cảm giác, dành riêng cho những hiểu biết mới mẻ. Bằng cách điều chỉnh vào những cảm giác mới và hàng ngày - từ cảm giác bàn chân trên đường phố đông đúc đến tiếng chim hót trong công viên - chúng ta có thể kích hoạt mạng lưới cảm giác. Khi căng thẳng hoặc bị mắc kẹt, chúng ta có thể tạm dừng để chú ý và cảm nhận thế giới sôi nổi, sống động xung quanh mình và tăng cường khả năng phục hồi, sức khỏe, hạnh phúc và sự sáng tạo bất kể ở nơi nào, ngay thời điểm hiện tại.\nDựa trên hàng thập kỷ nghiên cứu khoa học và đầy đủ các bài tập đơn giản cùng với kỹ thuật tâm lý thực tế để thành thạo \"săn lùng cảm giác\", “Trọn vẹn từng giác quan” khám phá sức mạnh của trải nghiệm cảm giác để giải phóng chúng ta khỏi những lối mòn và điểm chết - và giúp chúng ta thành công xử lý tất cả các thử thách của cuộc sống.', NULL, 0, 130, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (41, 'Cội Nguồn Của Hạnh Phúc', 'Bruce Hood', 16, 9, 2026, '14.5 x 20.5 x 1.5', 300.00, 308, 'Bìa mềm', 168000.00, 'Cội Nguồn Của Hạnh Phúc\nTừ xưa đến nay, nhân loại vẫn luôn đau đáu về những câu hỏi cơ bản như làm thế nào để có hạnh phúc, và cội nguồn của hạnh phúc là gì.\nHàng ngàn năm qua, triết học, tôn giáo và nghệ thuật đã đưa ra nhiều lời giải thích tiệm cận với vấn đề. Dẫu vậy, phần nhiều trong số đó vẫn chỉ là những chiêm nghiệm về cuộc sống mà thế hệ sau thừa hưởng từ các bậc tiền hiền, hoặc thậm chí dựa vào những niềm tin tôn giáo nội sinh ở từng vùng đất. Rốt cuộc, chúng ta vẫn còn thiếu góc nhìn dựa trên bằng chứng khoa học. Chính khoảng trống đó đã thôi thúc Bruce Hood – Giáo sư bộ môn Tâm lý học Phát triển trong xã hội tại trường Đại học Bristol – viết cuốn sách \n“Cội nguồn của hạnh phúc”\n (tựa gốc: \nThe Science of Happiness: Seven Lessons for Living Well\n) nhằm giải mã hạnh phúc dựa trên tất cả những nghiên cứu định tính lẫn thực nghiệm.\nBruce Hood từng giảng dạy tại nhiều trường đại học lớn như Đại học College London (UCL), Viện Công nghệ Massachusetts (MIT), Đại học Havard, và hiện là giáo sư tại Đại học Bristol. Trong nhiều năm, ông nhận thấy một nghịch lý rằng sinh viên ngày càng chú trọng đến thành tích học tập nhưng dường như ít hạnh phúc hơn các thế hệ sinh viên trước. Họ lo lắng, cô đơn, căng thẳng, và mất đi niềm vui khám phá tri thức. Từ đó, ông mở khóa học thử nghiệm “Khoa học về Hạnh phúc”, thu hút hàng trăm học viên và mang lại nhiều kết quả tích cực. Những điều ông đúc kết được thông qua cuộc thử nghiệm này chính là nền tảng để ông viết \n“Cội nguồn của hạnh phúc”\n.\nDựa trên bốn thập niên nghiên cứu về khoa học thần kinh và tâm lý học phát triển, Bruce Hood đã mang lại một góc nhìn mới mẻ về việc làm thế nào để hạnh phúc và những điều ngăn trở chúng ta tìm đến hạnh phúc từ trước đến nay. Tất cả được ông  thâu tóm trong 7 bài học, bao gồm:\n1. Chuyển đổi cái tôi – chứng minh rằng tính vị kỷ bẩm sinh dễ dẫn đến bất hạnh, hạnh phúc tăng khi ta giảm tập trung vào bản thân.\n2. Tránh sự cô lập – cho thấy con người là sinh vật xã hội và sự cô lập sẽ làm suy yếu sức khỏe tinh thần và thể chất.\n3. Khước từ những so sánh tiêu cực – hiểu cơ chế so sánh cố hữu của bộ não, từ đó học cách từ bỏ sự so sánh để nâng cao hạnh phúc.\n4. Lạc quan hơn để hạnh phúc hơn – chứng minh não bộ thiên về tiêu cực, do đó cần rèn luyện sự lạc quan để tái cấu trúc cách xử lý thông tin.\n5. Kiểm soát sự chú ý – phát triển khả năng tập trung thay vì để tâm trí trôi dạt, bởi vì hạnh phúc chỉ đến khi biết tập trung vào hiện tại.\n6. Kết nối với người khác – chứng minh lợi ích tâm lý từ sự gắn kết xã hội.\n7. Đứng ngoài cái tôi – học cách nhìn thế giới bằng một lăng kính vị tha hơn, để thấy rằng hạnh phúc không chỉ là của riêng ta.\nTất nhiên, mỗi bài học đưa ra đều dựa trên cơ sở khoa học – cả lý thuyết lẫn nghiên cứu thực nghiệm cùng những ví dụ thực tế - và được đúc kết ở mức độ khái quát đầy thuyết phục. Trọng tâm của những bài học Giáo sư Bruce Hood muốn chúng ta nhận ra là hạnh phúc không đơn thuần nằm ở bên trong hay bên ngoài, mà là sự cân bằng giữa quan điểm vị kỷ và vị tha, giữa việc tập trung vào hạnh phúc của bản thân và sự kết nối, chia sẻ với những người khác.\nVì lẽ đó, \n“Cội nguồn của hạnh phúc”\n không phải là một cuốn sách “tu dưỡng cái tôi”. Thậm chí, ở nhiều phương diện, nó khiến bạn nhận thấy sự cần thiết phải “tiêu hủy cái tôi”. Bởi cái tôi quá vị kỷ có thể là điều ngăn trở chúng ta hạnh phúc. Tuy nhiên, chúng ta cũng không nên cố gắng loại bỏ ý thức về cái tôi bằng cách trở nên hoàn toàn vị tha. Nếu chỉ nghĩ và cảm thông cho người khác, chúng ta có nguy cơ đánh mất hoàn toàn ý niệm về bản thân, và điều này cũng quan trọng đối với sức khỏe tâm thần của chúng ta không kém sự kết nối với người khác.\nKết nối tinh thần phương Đông với khoa học phương Tây, \n“Cội nguồn của hạnh phúc”\n hướng đến mục tiêu giúp người đọc hiểu, ứng dụng và duy trì hạnh phúc như một năng lực có thể rèn luyện. Bởi suy cho cùng, hạnh phúc bền vững chỉ được thiết lập khi cá nhân vừa giữ được bản ngã, vừa mở rộng năng lực thấu cảm và hành động vì người khác. Như Giáo sư Bruce Hood nhấn mạnh: “Đạt được sự cân bằng giữa cái tôi vị kỷ và cái tôi vị tha là chìa khóa của hạnh phúc”.\nThông tin tác giả\nBruce Hood\n là Giáo sư bộ môn Tâm lý học Phát triển trong Xã hội tại trường Đại học Bristol, Vương quốc Anh, từ năm 1999. Ông lấy bằng tiến sĩ ngành khoa học thần kinh tại Đại học Cambridge và sau đó giảng dạy lần lượt tại các trường Đại học College London (UCL), Viện Công nghệ Massachusetts (MIT) và Đại học Havard. Ông nghiên cứu sự phát triển của trẻ em, sự nhận dạng bản thân và tính tự chủ. Trong năm năm gần đây, ông tập trung nghiên cứu làm thế nào để con người trở nên hạnh phúc hơn. Ông đã viết năm quyển sách khoa học thường thức được xuất bản ở hơn ba mươi quốc gia và  Cội nguồn của hạnh phúc là quyển sách gần đây nhất của ông.\nHood là thành viên danh dự của Hiệp hội Tâm lý học Hoa Kỳ, thành viên của Học viện Hoàng gia Anh quốc và Hiệp hội Tâm lý học Anh quốc. Ông xuất hiện nhiều trên đài phát thanh và truyền hình, và từng đóng vai trò chính trong một tập gần đây của loạt phim về sinh thái Living in the Future’s Past (tạm dịch: Sống trong quá khứ của tương lai) được giải thưởng vào năm 2019.', NULL, 0, 125, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (42, 'Cởi Trói Linh Hồn - Hành Trình Vượt Qua Giới Hạn Của Chính Mình', 'Michael A. Singer', 16, 11, 2022, '14.5 x 20.5 x 1.5', 300.00, 304, 'Bìa mềm', 124000.00, 'Cởi Trói Linh Hồn - Hành Trình Vượt Qua Giới Hạn Của Chính Mình\nNếu đã và đang loay hoay với câu hỏi “Tôi là ai trong cuộc đời này?” thì \nCởi trói linh hồn\n của tác giả Michael A. Singer là cuốn sách là dành cho bạn.\nKhông phải ngẫu nhiên mà \nCởi trói linh hồn (The Untethered Soul)\n đã bán được hơn một triệu bản và trở thành Bestseller số 1 theo bình chọn của tờ báo danh tiếng New York Times. Những vấn đề của “cái tôi” mỗi người được bày biện ra, xếp đặt tỉ mỉ từ những điều giản dị đến vi tế nhất trong sách khiến người đọc vỡ òa với những phát hiện về chính mình. Bằng lối hành văn dẫn dắt lôi cuốn, nói về tâm linh nhưng dựa trên cơ sở khoa học, \nCởi trói linh hồn\n khơi mở tất thảy những bí ẩn mà chúng ta đã vô tình hay chủ ý ẩn giấu. Đây chính là là lý do cuốn sách chạm được đến nhiều độc giả đến vậy.\nCởi trói linh hồn\n bắt đầu bằng cách dẫn dắt người đọc đi qua mối quan hệ giữa bản thân với những ý nghĩ và cảm xúc của chính mình, giúp độc giả khám phá nguồn gốc và những biến động của năng lượng bên trong. Sau đó, nó đào sâu vào những gì bạn có thể làm để giải phóng bản thân khỏi những ý nghĩ, cảm xúc và những hình thái năng lượng quen thuộc làm giới hạn tâm thức của bạn. Cuối cùng, với cách diễn giải đầy minh triết, cuốn sách này sẽ mở cánh cửa đến một cuộc đời mà ở đó con người sâu thẳm bên trong bạn được sống một cách tự do.\nNhận xét về cuốn sách, Abdul Aziz Said, Giáo sư khoa Nghiên cứu Hòa bình (Peace Studies), Chủ tịch khoa Hòa bình Hồi giáo (Islamic Peace), Đại học Hoa Kỳ không tiếc lời: “\nCởi trói Linh hồn\n là liệu pháp tuyệt vời trên con đường nhận thức tâm linh. Cuốn sách được viết với văn phong rõ ràng và đầy sức thuyết phục. Michael Singer tạo một bước đệm vững chắc cho những ai đang tiến trên hành trình tâm linh”.\nĐồng quan điểm, Louis Chiavacci, Phó chủ tịch Ngân hàng Merrill Lynch, một trong mười lăm Nhà cố vấn đầu tư hàng đầu của Hoa Kỳ theo xếp hạng của Barron cho rằng, tác giả Michael Singer đã khai mở tâm trí ông hướng đến một chiều kích tư duy hoàn toàn mới. Thông qua \nCởi trói linh hồn\n, người đọc được thử thách cả về tâm lý và trí tuệ theo một cách thức đầy mới mẻ và thú vị. “Có lẽ cần phải đọc không chỉ một lần và tốn nhiều giờ để soi tỏ nội tâm, nhưng \nCởi trói Linh hồn\n là cuốn sách cần-phải-đọc cho bất kỳ ai muốn tìm kiếm một sự hiểu biết sâu hơn về bản thân và chân lý”, vị doanh nhân này nhấn mạnh.\nQuả thực, Michael A. Singer có lối viết cực kỳ linh hoạt, có khi chậm rãi tỉ tê, có khi hào hứng sôi nổi, đầy tính khích lệ và cổ vũ. Giống như ông đang mỉm cười nhìn sâu vào mắt mỗi người, vì thấy rằng chúng ta đang bắt đầu tự tìm được hành trình riêng để vượt qua giới hạn mà mình tự đặt ra. Thú vị nhất là bất cứ vấn đề nào, dù nhỏ hay lớn, Singer cũng có dẫn chứng hoặc ví dụ đích đáng đi kèm, đó là cách mà ông khiến mọi thứ đều trở nên dễ hiểu và dễ chạm tới. “Rất ít người hiểu được trái tim. Thực ra, trái tim bạn là một trong những kiệt tác của sáng tạo. Nó là một nhạc cụ kỳ diệu”. Singer viết về khái niệm “trái tim – trung tâm của năng lượng nội tại” như thế!\nTừng vấn đề, từng gút mắc đều lần lượt được gợi mở và giải quyết trong suốt hành trình vượt qua giới hạn của chính mình, với 5 giai đoạn cũng là 5 phần của cuốn sách: Thức tỉnh tâm thức – Trải nghiệm năng lượng – Giải phóng bản thân – Vượt qua rào cản của chính mình – Sống đúng nghĩa. Đó là một hành trình rất khoa học, phát xuất từ trải nghiệm nội tâm sâu sắc đã đưa tác giả tới con đường nghiên cứu, thực hành yoga và thiền định.\nThông tin tác giả\nMichael A. Singer\n sinh sống ở Florida, Mỹ. Ông là người thành lập trung tâm yoga và thiền Temple of the Universe tại quê nhà. Ông còn là diễn giả nổi tiếng với các bài nói chuyện về việc giải phóng bản thân, tìm kiếm những giá trị đích thực trong cuộc sống.\nMichael A. Singer từng viết cuốn The Search for Truth anh Three Essays on Universal Law: Karma, Will and Love, bàn về sự giao thoa triết lý phương Đông và phương Tây.', NULL, 0, 135, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (43, 'Diễn Biến Tâm Lý Hành Vi', 'Khánh Phương', 16, 15, 2025, '13 x 20 x 1.2', 300.00, 242, 'Bìa mềm', 138000.00, 'Diễn Biến Tâm Lý Hành Vi\nDIỄN BIẾN TÂM LÝ HÀNH VI – NGHỆ THUẬT ĐỌC VỊ ĐỂ LÀM CHỦ MỌI CUỘC GIAO TIẾP\nWarren Buffett cho rằng: “Nếu bạn không thể giao tiếp, trò chuyện với người khác và diễn đạt những ý tưởng thì bạn đang bỏ lỡ tiềm năng của mình”. \nBất cứ mục đích nào, ấn tượng sâu sắc trong lần đầu gặp gỡ, chốt sale sản phẩm nhanh chóng, thuyết phục hội đồng đưa ra quyết định theo hướng bạn muốn... đều sẽ có thể đạt được khi bạn nắm trong tay kỹ năng giao tiếp thượng thừa. \nĐiều quan trọng là bạn phải chủ động trong cuộc nói chuyện, dẫn dắt và nắm bắt tốt cảm xúc, ý muốn của người khác. Nói theo kiểu của Đắc nhân tâm là “Muốn lấy mật, đừng phá tổ ong”. \nDiễn biến tâm lý hành vi \nmang đến một trải nghiệm đọc thay thế các khóa học, các giờ ngồi nghe giảng, để bạn có thể mang đi bất cứ nơi đâu như cuốn cẩm nang nhỏ. Trong giao tiếp, khả năng đọc vị và thấu hiểu suy nghĩ của người khác không chỉ là việc nhận dạng, hiểu biết mà còn là cảm nhận sâu sắc những cảm xúc, quan điểm mà người đối diện đang diễn đạt. Trong thế giới giao tiếp ngày càng phức tạp và đa dạng, việc thấu hiểu tâm lý và cảm xúc của người khác là một kỹ năng quý giá, là chìa khóa mở ra cánh cửa xây dựng và duy trì những mối quan hệ bền vững.', NULL, 0, 140, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (44, 'Khi Người EQ Cao Yêu - Bí Kíp Thả Thính Siêu Dính', 'Lizi', 16, 8, 2026, '13 x 20 x 1.5', 300.00, 296, 'Bìa mềm', 125000.00, 'Khi Người EQ Cao Yêu - Bí Kíp Thả Thính Siêu Dính\nBạn từng theo đuổi ai đó, nhắn hàng chục tin mà người ta chỉ seen không rep? Hay từng thả thính khéo đến mấy mà đối phương vẫn chẳng rung động? Thật ra, vấn đề không nằm ở ngoại hình hay vận may, mà nằm ở EQ - trí tuệ cảm xúc khi yêu. \nTrong tình yêu, chiến thắng không thuộc về người biết chủ động, mà là người hiểu và kiểm soát được trái tim mình. Và đó cũng chính là lý do bạn cần một “người dẫn đường”, để học cách thấu hiểu cảm xúc, giữ lý trí đủ sáng suốt mà vẫn yêu hết mình.\n“Khi người EQ cao yêu”\n là cuốn cẩm nang tình cảm hiện đại dành cho những cô gái thông minh, muốn yêu bằng cả trái tim nhưng vẫn giữ được giá trị của bản thân. Với giọng văn hóm hỉnh, tinh tế và gần gũi cùng các tips thực tế, tác giả Lizi mang đến những góc nhìn mới mẻ và những lời khuyên sâu sắc, giúp độc giả - đặc biệt là phái nữ - biết cách yêu trọn vẹn mà không đánh mất chính mình.\nXuyên suốt cuốn sách, tác giả dẫn dắt người đọc qua từng giai đoạn của tình yêu, từ khi còn là “mập mờ” cho tới thời điểm mối quan hệ dần sâu sắc. Mỗi chương đều gắn liền với những tình huống rất đời thường như:\n- Phải làm sao khi người mình thích cứ hững hờ? \n- Đối đáp khéo léo ra sao khi đối phương chất vấn bạn? \n- Phải làm gì khi đối phương bỗng dưng lạnh nhạt? \n- Cách trả lời 100 điểm khi đàn ông khen bạn xinh\n- Cách cứu rỗi mối quan hệ có nguy cơ “đứt gánh giữa đường”\n…\nCàng đọc, bạn càng nhận ra: Người EQ cao không “chiến thắng” trong tình yêu nhờ mưu mẹo, mà nhờ sự điềm tĩnh và bản lĩnh.\nĐây không chỉ là cuốn sách dành cho người đang yêu, mà còn cho cả những ai muốn học cách yêu chính mình trước khi dành tình cảm cho người khác. Khép lại những trang sách cuối cùng, bạn sẽ nhận ra: EQ chính là “chiếc la bàn” giúp ta không lạc hướng giữa những cảm xúc hỗn độn. Để dù yêu ai, bạn vẫn không quên yêu chính mình!', NULL, 0, 145, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (45, 'Sticker Bóc Dán Lấp Lánh - Thời Trang Anime', 'Huyền Linh', 17, 15, 2026, '21 x 21 x 0.2 cm', 300.00, 24, 'Bìa mềm', 48000.00, 'Sticker Bóc Dán Lấp Lánh - Thời Trang Anime\n \nBộ “Thời trang Anime” gồm 3 cuốn là dạng sách stickers trang điểm – phối đồ công chúa, mang đến thế giới anime lung linh và đầy sáng tạo. Mỗi cuốn bao gồm nhiều hình dán quần áo, phụ kiện, kiểu tóc đa dạng, giúp các bạn nhỏ tự do mix & match để tạo nên những nhân vật công chúa anime theo phong cách riêng. Bộ sách không chỉ giúp phát triển óc thẩm mỹ và khả năng sáng tạo mà còn mang lại những giờ phút giải trí vui nhộn, nhẹ nhàng.', NULL, 0, 150, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (46, 'Tập Vẽ Theo Nét - Song Ngữ Anh-Việt', 'PHAN MINH ĐẠO', 17, 8, 2026, '20.5 x 20.5 x 0.4 cm', 300.00, 20, 'Bìa mềm', 35000.00, 'Tập Vẽ Theo Nét - Song Ngữ Anh-Việt\n \nTẬP VẼ THEO NÉT (SONG NGỮ ANH – VIỆT) là bộ sách luyện vẽ và học từ vựng sinh động dành cho trẻ nhỏ. Bé sẽ từng bước vẽ theo các nét cơ bản để hoàn thiện hình ảnh các sinh vật biển như cá, rùa, bạch tuộc, cá heo… trong thế giới đại dương kỳ thú. Nội dung song ngữ Anh – Việt giúp trẻ làm quen từ vựng mới một cách tự nhiên, ghi nhớ dễ dàng qua hình ảnh minh họa rõ nét. Cuốn sách hỗ trợ rèn luyện sự khéo léo, khả năng quan sát và phát triển tư duy sáng tạo, mang đến trải nghiệm vừa học vừa chơi đầy hứng thú.', NULL, 0, 155, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (47, 'Gieo Mầm Phẩm Chất - 500 Câu Chuyện Bài Học Lớn Nhỏ', 'ThS. NGUYỄN THỊ BẮC THÁI', 17, 15, 2026, '20.5 x 14.5 x 1 cm', 300.00, 110, 'Bìa mềm', 58000.00, 'Gieo Mầm Phẩm Chất - 500 Câu Chuyện Bài Học Lớn Nhỏ\n \n\"Gieo Mầm Phẩm Chất - 500 Câu Chuyện Bài Học Lớn Nhỏ\" (tác giả ThS. Nguyễn Thị Bắc Thái) là bộ sách giáo dục nhân cách ý nghĩa cho trẻ, bao gồm các chủ đề như Tình Cha, Tình Thầy Trò. Bộ sách gieo hạt mầm yêu thương, lòng biết ơn và sự gắn kết gia đình thông qua các câu chuyện nhỏ.', NULL, 0, 160, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (48, 'Lọ Thuốc Thần Cho Cơ Thể Khỏe Mạnh-Đánh Bại Yêu Quái Cong Vẹo', 'DONG DONG YA', 17, 16, 2026, '25.3 x 20.5 x 0.2 cm', 300.00, 40, 'Bìa mềm', 39000.00, 'Lọ Thuốc Thần Cho Cơ Thể Khỏe Mạnh-Đánh Bại Yêu Quái Cong Vẹo\nCô bạn Khả Khả bị yêu quái Cong Vẹo yểm bùa, khiến cho hai vai của bạn ấy cao thấp không đều nhau. Khả Khả buồn đến phát khóc, đúng lúc này, nàng tiên Cột Sống hiện ra và nói rằng sẽ giúp bạn ấy đi tìm lọ thuốc thần chữa khỏi bệnh cong vẹo cột sống. Để tìm được lọ thuốc thần, Khả Khả phải tới học ở chỗ chuyên gia về tư thế và chuyên gia về vận động, sau đó vượt qua các thử thách mà họ đặt ra. Trải qua bao khó khăn, liệu Khả Khả có thể thành công vượt qua thử thách không nhỉ? Em hãy mở sách ra và cùng Khả Khả bắt đầu hành trình lấy lại vóc dáng xinh đẹp của mình nhé.', 2, 0, 135, '2026-05-26 13:23:56', '2026-05-26 13:51:29', 1);
INSERT INTO `books` VALUES (49, 'Lọ Thuốc Thần Cho Cơ Thể Khỏe Mạnh-Hóa Giải Lời Nguyền Béo Phì', 'DONG DONG YA', 17, 16, 2026, '25.3 x 20.5 x 0.2 cm', 300.00, 40, 'Bìa mềm', 39000.00, 'Lọ Thuốc Thần Cho Cơ Thể Khỏe Mạnh-Hóa Giải Lời Nguyền Béo Phì\n \nĐôn Đôn bị gã yêu quái Béo Phì mê hoặc và ăn nhiều đến nỗi nàng tiên Cân Nặng phải hiện lên cảnh báo về thân hình “quá khổ” của bạn ấy. Nhưng để gầy đi đâu có dễ, Đôn Đôn phải vượt qua tất cả các cửa ải ở thành phố Thực Phẩm, thành phố Vận Động và thành phố Cảm Xúc. Vậy những chướng ngại vật nào đang chờ đón Đôn Đôn và liệu bạn ấy có thể vượt qua chúng không nhỉ? Em hãy mở sách ra và cùng Đôn Đôn lên đường tìm kiếm lọ thuốc thần hóa giải lời nguyền béo phì nhé.', NULL, 0, 130, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (50, 'Tô Màu Baby Three Ngọt Ngào-Tặng Kèm Sticker Đáng Yêu', 'HUYỀN LINH', 17, 15, 2026, '21 x 21 x 0.2 cm', 300.00, 22, 'Bìa mềm', 32000.00, 'Tô Màu Baby Three Ngọt Ngào-Tặng Kèm Sticker Đáng Yêu\n \nTô màu Baby Three là cuốn sách tô màu dễ thương, với những nhân vật Baby Three ngộ nghĩnh, gần gũi và tràn đầy năng lượng.\nNét vẽ đơn giản, dễ tô giúp bé thư giãn, rèn luyện khả năng tập trung, phối màu và phát triển trí tưởng tượng một cách tự nhiên.\nMột cuốn sách tô màu nhẹ nhàng, để mỗi trang sách là một khoảnh khắc vui vẻ của bé', NULL, 0, 125, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (51, 'Tô Màu Baby Three Dễ Thương-Tặng Kèm Sticker Đáng Yêu', 'HUYỀN LINH', 17, 15, 2026, '21 x 21 x 0.2 cm', 300.00, 26, 'Bìa mềm', 32000.00, 'Tô Màu Baby Three Dễ Thương-Tặng Kèm Sticker Đáng Yêu\n \nTô màu Baby Three là cuốn sách tô màu dễ thương, với những nhân vật Baby Three ngộ nghĩnh, gần gũi và tràn đầy năng lượng.\nNét vẽ đơn giản, dễ tô giúp bé thư giãn, rèn luyện khả năng tập trung, phối màu và phát triển trí tưởng tượng một cách tự nhiên.\nMột cuốn sách tô màu nhẹ nhàng, để mỗi trang sách là một khoảnh khắc vui vẻ của bé', NULL, 0, 140, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (52, 'Capypara Và Những Người Bạn', 'KHÁNH HUYỀN', 17, 15, 2026, '19 x 19 x 0.2 cm', 300.00, 12, 'Bìa mềm', 36000.00, 'Capypara Và Những Người Bạn\n \nBộ stickers “Capybara và những người bạn” gồm 6 cuốn là thế giới đáng yêu ngập tràn những hình dán sinh động về capybara và hội bạn thân vui nhộn. Mỗi cuốn mang đến nhiều chủ đề khác nhau với màu sắc tươi sáng, nét vẽ dễ thương, phù hợp để trang trí sổ tay, nhật ký, thiệp hay đồ dùng học tập. Bộ stickers không chỉ giúp tăng thêm niềm vui sáng tạo mà còn mang lại những khoảnh khắc thư giãn, dễ thương cho các bạn nhỏ và những ai yêu thích capybara.', NULL, 0, 150, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (53, 'Tư Duy Khác Biệt - Rối Loạn Tăng Động Giảm Chú Ý - ADHD', 'Katia Fredriksen, Yael Rothman, Jennifer Ball-Cordero', 17, 14, 2026, '20.5 x 20.5 x 0.5', 300.00, 40, 'Bìa mềm', 39000.00, 'Tư Duy Khác Biệt - Rối Loạn Tăng Động Giảm Chú Ý - ADHD\nTrẻ em vẫn có thể phát triển tốt với ADHD!\nCuốn sách \nTư duy khác biệt - Rối loạn tăng động giảm chú ý - ADHD\n được viết như một người bạn đồng hành thân thiện, giúp trẻ và gia đình, thầy cô hiểu rằng cách suy nghĩ riêng biệt của các em không phải là trở ngại.\nThông qua ngôn ngữ nhẹ nhàng, giản dị và giàu kiến thức khoa học, cuốn sách giải thích ADHD là gì, cách bộ não hoạt động và vì sao sự khác biệt có thể nuôi dưỡng óc sáng tạo và trí tò mò.\nKết hợp với hình minh họa sinh động và các câu hỏi khơi gợi tư duy, cuốn sách giúp trẻ hiểu rõ hơn về ADHD, đồng thời gợi ý nhiều “chiến lược” tích cực để các em vượt qua khó khăn và phát huy thế mạnh, từ đó giúp các em tự tin trên hành trình xây dựng một tương lai tốt đẹp.', NULL, 0, 155, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (54, 'Từ Thức Gặp Tiên - Truyện Cổ Tích Việt Nam Đặc Sắc (SN)', 'PHẠM NGỌC TUẤN', 17, 9, 2026, '26 x 19 x 0.2 cm', 300.00, 15, 'Bìa mềm', 26000.00, 'Từ Thức Gặp Tiên - Truyện Cổ Tích Việt Nam Đặc Sắc (SN)\n \nNgay thuở ấu thơ, có lẽ không một người Việt nào lại không được nghe kể những câu chuyện cổ tích thấm đẫm vẻ đẹp tâm hồn dân tộc; và rất tự nhiên, những câu chuyện ấy đã nuôi dưỡng ước mơ tuổi thơ và theo ta đi suốt cuộc đời. Để giúp trẻ hiểu và cảm nhận rõ hơn cái hay, cái đẹp của những câu chuyện vốn chỉ được truyền miệng trước kia, Đông A giới thiệu tới phụ huynh và các em nhỏ bộ sách \nTruyện cổ tích Việt Nam đặc sắc\n, 10 tập, song ngữ.\nBộ sách tuyển chọn kỹ lưỡng 10 câu chuyện đặc sắc nhất trong kho tàng cổ tích Việt Nam\n: Lạc Long Quân Âu Cơ, Chử Đồng Tử Tiên Dung, Mỵ Châu Trọng Thủy, Sơn Tinh Thủy Tinh, Tấm Cám, Từ Thức gặp Tiên, Thạch Sanh, Thánh Gióng, Sọ Dừa, Cây khế.\nBộ sách sẽ giúp các em làm quen với những nhân vật tuyệt vời như chàng Thạch Sanh dũng cảm, cậu Sọ Dừa thông minh, hay cô Tấm thảo hiền… Đặc biệt, với những minh họa  sống động, đầy ắp sắc màu, các em sẽ được thỏa sức bay bổng trong thế giới thần tiên, từ đó nuôi dưỡng tâm hồn, chắp cánh cho những ước mơ để đi đến thành công trong tương lai.\nĐặc biệt, bộ sách được trình bày song ngữ Anh - Việt, giúp bạn đọc nhỏ tuổi làm quen với tiếng Anh thông qua những câu chuyện quen thuộc. Cách tiếp cận này hỗ trợ mở rộng vốn từ, tăng khả năng tiếp nhận ngôn ngữ một cách tự nhiên, nhẹ nhàng.', NULL, 0, 160, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (55, '(KSD-HET)HƯỚNG DẪN HỌC TỐT TIẾNG ANH 12', 'Đang cập nhật', 18, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 32000.00, 'Tác giả:\nMai Lan Hương , Nguyễn Thanh Loan\nHình thức bìa:\nBìa Mềm', NULL, 0, 120, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (56, '(KSD-HET)ÔN LUYỆN CẤP TỐC MÔN NGỮ VĂN KỲ THI 9 VÀO LỚP 10 THPT', 'Đang cập nhật', 18, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 71000.00, 'Tác giả:\nNguyễn Phước Lợi, Tiêu Thị Lan, Đoàn Thị Như Ý\nHình thức bìa:\nBìa Mềm', NULL, 0, 135, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (57, '100 Bài Văn Mẫu Lớp 9', 'Đang cập nhật', 18, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 76000.00, 'Đọc sách là phương cách quan trọng để đạt tới học vấn và hình thành nhân cách. Trong thực tế, tác dụng của đọc sách không chỉ dùng lại ở việc tiếp thu và đọc sách còn là một phương thức để hoàn thiện mọi mặt của con người.\n\n\nNhà văn M. Gorky đã từng nói: “Văn học là nhân học”. Văn học là bộ môn học về con người, không phải chỉ là cái con người sinh học với đầy đủ chân, tay, mắt, mũi, tim, mà đó là những con người với cuộc sống tinh thần phong phú và đa dạng của họ. Học văn là để hiểu sâu hơn tâm hồn con người, và đồng thời cũng là để học cách làm người. Để học tập tốt môn Ngữ văn, bên cạnh việc học tập trên lớp từ thầy cô, các bạn học sinh cần tự học, nghiêm túc nghiên cứu các tài liệu để nắm vững kiến thức, đồng thời tạo động lực trong học tập.\n\n\nCuốn sách \n100 bài văn mẫu lớp 9\n giúp các bạn học sinh dễ dàng tìm đọc một số tài liệu tham khảo bổ sung thêm kiến thức, đồng thời giúp các bạn học tốt môn Ngữ văn hơn.', NULL, 0, 130, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (58, '150 BÀI VĂN HAY 10 (DÙNG CHUNG 3 BỘ)', 'Đang cập nhật', 18, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 100500.00, 'Tác giả:\nThái Quang Vinh, Phạm Anh Tú', 3, 0, 125, '2026-05-26 13:23:56', '2026-05-26 13:51:31', 1);
INSERT INTO `books` VALUES (59, '150 BÀI VĂN HAY 5 (THEO CT GDPT MỚI)', 'Đang cập nhật', 18, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 69000.00, 'Tác giả:\nTrần Đức Niềm, ThS Lê Thị Nguyên, Trần Thảo Linh', NULL, 0, 140, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (60, '150 BÀI VĂN HAY 7  (DÙNG CHUNG CÁC BỘ SGK HIỆN HÀNH)', 'Đang cập nhật', 18, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 95000.00, 'Tác giả:\nThái Quang Vinh, Trần Đức Niềm, Lê Thị Nguyên,Nguyễn Phước Lợi\nHình thức bìa:\nBìa Mềm', NULL, 0, 145, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (61, '150 BÀI VĂN HAY LỚP 11 (BS THEO CHƯƠNG TRÌNH GDPT MỚI)', 'Đang cập nhật', 18, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 100500.00, 'Tác giả:\nThái Quang Vinh, Phạm Anh Tú', NULL, 0, 150, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (62, '150 Bài Văn Hay Lớp 11 (Dùng chung cho các bộ SGK hiện hành)', 'Đang cập nhật', 18, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 100000.00, 'Các em học sinh thân mến!\n\n\nCác em đang cầm trên tay cuốn 150 bài văn hay 11 bao gồm hầu hết những bài làm văn về các bài giảng văn ở chương trình lớp 11 bắt đầu thực hiện từ năm học 2007-2008.\n\n\nCuốn sách rất đa dạng về những biểu đề, về nội dung khái quát cũng như nội dung rất cụ thể của kiến thức chương trình. Nó được viết bởi rất nhiều giọng văn để thỏa mãn trình độ của mọi đối tượng học sinh. Vì thế, các em có thể lựa chọn cho mình một cách tiếp cận, một giọng điệu văn thích hợp.\n\n\nỞ chương trình Ngữ văn 11 (phần văn học), các em tiếp tục học phần Văn học trung đại và đặc biệt là tiếp xúc với rất nhiều tác phẩm, tác giả tiêu biểu cho một thời đại rực rỡ của Văn học Việt Nam từ đầu thế kỉ XX đến 1945. Các em cũng tiếp xúc với các nhà văn, nhà thơ lớn của nhân loại từ thế kỉ XV đến đầu thế kỉ XX.\n\n\nNhững gì sách giáo khoa đưa vào chương trình và yêu cầu chúng ta soạn bài, làm bài là kiến thức chuẩn. Để hiểu thấu đáo, chúng ta cần phải đào sâu và tiếp xúc với rất nhiều đề bài cụ thể với nhiều cách nhìn, cách suy nghĩ.\n\n\nCuốn sách sẽ là tài liệu tốt cho các em muốn học tốt Văn 11. Tuy nhiên, do ý thức rằng đây là phần chương trình rất quan trọng của các đề thi đại học nên chúng tôi muốn những em say mê bộ môn có điều kiện tiếp xúc với những bài văn khác liên quan tới bài học chính khoá để có khả năng mở rộng đào sâu thêm ở những bài viết của mình. Vì vậy, trong sách này sẽ có một loại bài liên quan tới tác giả, tác phẩm mà các em đang học.\n\n\nChúng tôi cũng cung cấp một số đề và dàn ý, dàn bài để các em tham khảo và tập làm quen với đề bài sẽ ra ở các kì thi.\n\n\nHi vọng cuốn sách này sẽ là người bạn đồng hành tốt nhất trong suốt quá trình học Ngữ văn và tiếp bước cho lớp cuối bậc Trung học phổ thông.\n\n\nChúc các em thành công.', NULL, 0, 155, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (63, '150 Bài Văn Hay Lớp 3 (Dùng chung cho các bộ SGK hiện hành)', 'Đang cập nhật', 18, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 59000.00, 'Văn hay chữ tốt là cả một quá trình rèn luyện lâu dài trong suốt cuộc đời của mỗi con người. Để giúp các em có được lời hay ý đẹp trong nói và viết, chúng tôi biên soạn cuốn: \n150 BÀI VĂN HAY 3\n.\n\n\nNhằm khơi dậy tình yêu cho các em đối với bộ môn này. Cuốn sách dựa vào nội dung chương trình cốt lõi của cải cách giáo dục lớp Ba, và nâng cao thêm một số đề bài, với tham vọng sẽ giúp các em thực hiện tốt chương trình lớp Ba mới, đồng thời khuyến khích sự sáng tạo, giải quyết các đề bài cụ thể theo cách nghĩ và cảm xúc riêng của mỗi em trên cơ sở những bài làm gợi mở trong cuốn sách. Mong rằng cuốn sách sẽ đáp ứng nhu cầu đọc sách tham khảo cho các thầy cô giáo, phụ huynh và học sinh. Bậc Tiểu học là nền tảng, là chân đế vững chắc nhất trong bước đường học vấn của mỗi con người. Rất mong các em học sinh lớp Ba nỗ lực, tự bồi dưỡng kĩ năng làm văn từ những bước đi đầu tiên bậc Tiểu học, để những năm học tiếp theo ở các lớp trên các kĩ năng dùng từ, đặt câu, nói, viết... đúng chuẩn và đạt được những kì vọng mà giáo viên và phụ huynh ao ước.', NULL, 0, 160, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (64, '207 ĐỀ VÀ BÀI VĂN HAY 5 (DÙNG CHUNG CÁC BỘ SGK HIỆN HÀNH)', 'Đang cập nhật', 18, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 79000.00, 'Tác giả:\nThS Lê Thị Nguyên, Nguyễn Bảo Khang', NULL, 0, 135, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (65, '(KSD-893535263050)NHÀ CÓ 5 NÀNG DÂU T13', 'Đang cập nhật', 19, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 23500.00, 'Tác giả:\nNegi Haruba\nHình thức bìa:\nBìa Mềm', 2, 0, 130, '2026-05-26 13:23:56', '2026-05-26 13:52:24', 1);
INSERT INTO `books` VALUES (66, '(KSD-978604233938)SLAM DUNK T22-DELUXE EDITION', 'Đang cập nhật', 19, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 60000.00, 'Tác giả:\nTakehiko Inoue\nĐộ tuổi:\n14+', NULL, 0, 125, '2026-05-26 13:23:56', '2026-05-26 13:24:19', 1);
INSERT INTO `books` VALUES (67, '13 Giờ Sáng', 'LƯƠNG MINH QUANG', 19, 14, 2025, '19 x 13 x 0.8 cm', 300.00, 178, 'Bìa mềm', 88000.00, '13 Giờ Sáng\n \n13 Giờ Sáng - Khung Giờ Vô Thực Cho Những Câu Chuyện Bất Thường\nTrong cuộc sống hằng ngày vẫn luôn tồn tại những câu chuyện kì lạ xảy ra xung quanh ta. Những hình ảnh thoáng qua mà ta bắt gặp khi đi trên đường, những giấc mơ không đầu không cuối, những gương mặt ta gặp gỡ hằng ngày… tất cả tưởng chừng như vô thưởng vô phạt nhưng lại ẩn giấu những chuyện bất thường. “13 giờ sáng” là tuyển tập ghi lại một phần những câu chuyện kì bí, không thể lý giải bằng lẽ thường đó.\nTiếng mèo kêu giữa đêm là chuyện bình thường hay báo hiệu cho điều lạ thường nào đó?\nTại sao mỗi khi nhìn thấy ma-nơ-canh, nhiều người lại có cảm giác khó chịu đến rùng mình?\nLiệu người ở cùng phòng trọ với bạn có thật sự là người mà bạn vẫn gặp hằng ngày?\nVà con chó đội nón mê có thật sự đem tới tai ương như người ta đồn thổi hay là một điều kì bí chưa ai biết đến?', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (68, 'Astro Boy-Atom Cậu Bé Tay Sắt T8', 'TEZUKA OSAMU', 19, 4, 2025, '17.6 x 11.3 x 2 cm', 300.00, 416, 'Bìa mềm', 60000.00, 'Astro Boy-Atom Cậu Bé Tay Sắt T8\n \nASTRO BOY - Biểu tượng bất tử của truyện tranh Nhật Bản!\nHuyền thoại truyện tranh vượt thời gian đã trở lại. Hoàn chỉnh, hiện đại và vẫn vẹn nguyên tinh thần nhân văn sâu sắc. Sinh ra từ nỗi mất mát, Atom không chỉ là robot siêu mạnh, mà còn là hiện thân của lòng trắc ẩn, tinh thần chính nghĩa, công lý và hy vọng, thứ ánh sáng mà Họa sĩ Tezuka Osamu muốn trẻ em khắp thế giới tin tưởng và noi theo. Đây là một kiệt tác dành cho mọi thế hệ, vượt qua ranh giới tuổi tác và văn hóa, gieo mầm suy tưởng về trí tuệ nhân tạo, đạo đức công nghệ và tương lai của nhân loại. Ra đời năm 1951, \"Tetsuwan Atom\" nhanh chóng trở thành tượng đài của manga khoa học viễn tưởng, được dịch ra hàng chục ngôn ngữ trên toàn thế giới.', 2, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:52:27', 1);
INSERT INTO `books` VALUES (69, 'Bản Sách Tranh Hàng Xóm Của Tôi Totoro', 'Từ bộ phim của Hayao Miyazaki', 19, 4, 2026, '18 x 22 x 1.2', 300.00, 112, 'Bìa mềm', 120000.00, 'Bản Sách Tranh Hàng Xóm Của Tôi Totoro\n* Quà tặng chỉ dành cho bản in đầu\nKhám phá thế giới nhiệm màu của \"Hàng xóm của tôi Totoro\" với ấn bản SÁCH TRANH, cùng những điểm vô cùng đặc biệt.\nTừng trang truyện được chính Studio Ghibli lựa chọn kĩ lưỡng từ những thước phim gốc, kết hợp với lời kể dịu dàng và giàu cảm xúc.\nSách có hình thức bìa cứng sang trọng với tranh bìa được mua bản quyền riêng, khác biệt với bản gốc Nhật.\nRuột sách in màu 100% trên giấy C cao cấp. Toàn bộ quá trình in ấn được Studio Ghibli giám sát trực tiếp tại nhà in.\nCó 02 món quà tặng kèm là Bookmark Totoro và Card PVC xinh xắn với hình ảnh độc quyền!\nTất cả mang đến một tập sách với trải nghiệm đọc độc đáo, không thể thiếu trong bộ sưu tập của những ai yêu mến Totoro!\nThông tin tác giả\nHAYAO MIYAZAKI\nÔng sinh năm 1941 tại Tokyo, tốt nghiệp Đại học Gakushuin năm 1963 chuyên ngành Khoa học Chính trị và Kinh tế. Ông bắt đầu sự nghiệp tại Toei Animation, rồi gia nhập A Production, Zuiyo, Nippon Animation và Telecom, trước khi cùng Isao Takahata sáng lập Studio Ghibli năm 1985.\nTừ Lâu đài Cagliostro (1979) đến Cậu bé và con diệc (2023), Miyazaki đã đạo diễn nhiều kiệt tác như Vùng đất linh hồn - Bộ phim phá vỡ mọi kỉ lục phòng vé tại Nhật Bản (Giải Gấu Vàng Liên hoan phim Quốc tế Berlin lần thứ 52, giải Oscar lần thứ 75 cho phim hoạt hình xuất sắc nhất); Lâu đài bay của pháp sư Howl (Giải Osella tại Liên hoan phim Venice lần thứ 61); Gió nổi (Đề cử giải Oscar lần thứ 85 cho Phim hoạt hình xuất sắc nhất). Bộ phim mới nhất, Cậu bé và con diệc, cũng là tác phẩm giành nhiều giải thưởng danh giá, bao gồm phim hoạt hình xuất sắc nhất tại giải Oscar lần thứ 96, giải BAFTA lần thứ 77 và giải Quả cầu vàng lần thứ 81. Năm 2014 ông được trao tượng vàng Oscar danh dự và Giải Ramon Magsaysay (2024) vì những cống hiến trọn đời cho nghệ thuật hoạt hình.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (70, 'BẢNG XẾP HẠNG QUÂN VƯƠNG T15', 'Đang cập nhật', 19, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 42500.00, 'Tác giả:\nSousuke Toka\nĐộ tuổi:\n15+', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (71, 'BÌNH MINH U UẨN T7', 'Đang cập nhật', 19, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 107000.00, 'Tác giả:\nHidaka Shoko\nĐộ tuổi:\n18+', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (72, 'BLUE BOX T12', 'Đang cập nhật', 19, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 40000.00, 'Tác giả:\nKouji Miura\nĐộ tuổi:\n15+', 1, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:51:33', 1);
INSERT INTO `books` VALUES (73, 'BLUE LOCK T10', 'Đang cập nhật', 19, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 35000.00, 'BLUE LOCK T10\nMANG TRONG MÌNH ƯỚC MƠ TRỞ THÀNH SỐ 1 THẾ GIỚI, 300 TIỀN ĐẠO – 300 CÁI TÔI ĐÃ TẬP HỢP LẠI!!\nTại World Cup 2018, Nhật Bản phải dừng bước ở vòng 16 đội…\nĐáp lại điều này, Liên đoàn Bóng đá Nhật Bản đã thiết lập một cơ sở đào tạo mang tên BLUELOCK, nơi tập hợp 300 tiền đạo đang là học sinh trung học, nhằm hướng tới mục tiêu vô địch World Cup. Người đảm nhiệm vị trí huấn luyện viên, Ego Jinpachi khẳng định rằng, yếu tố cần thiết cho nền bóng đá Nhật Bản chính là “một tiền đạo có cái tôi cao nhất”. Và những tiền đạo vô danh như Isagi Yoichi sẽ thử sức trong một khóa huấn luyện sống còn, biến bản thân trở thành những kẻ mang cái tôi to lớn ấy!\nĐỂ MỘT LẦN NỮA HIỆN THỰC HÓA GIẤC MỘNG ĐĂNG QUANG WORLD CUP, NỀN BÓNG ĐÁ NHẬT BẢN PHẢI BỊ KHAI TỬ!!', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (74, 'BLUE LOCK T11', 'Đang cập nhật', 19, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 35000.00, 'BLUE LOCK T11\nMANG TRONG MÌNH ƯỚC MƠ TRỞ THÀNH SỐ 1 THẾ GIỚI, 300 TIỀN ĐẠO – 300 CÁI TÔI ĐÃ TẬP HỢP LẠI!!\nTại World Cup 2018, Nhật Bản phải dừng bước ở vòng 16 đội…\nĐáp lại điều này, Liên đoàn Bóng đá Nhật Bản đã thiết lập một cơ sở đào tạo mang tên BLUELOCK, nơi tập hợp 300 tiền đạo đang là học sinh trung học, nhằm hướng tới mục tiêu vô địch World Cup. Người đảm nhiệm vị trí huấn luyện viên, Ego Jinpachi khẳng định rằng, yếu tố cần thiết cho nền bóng đá Nhật Bản chính là “một tiền đạo có cái tôi cao nhất”. Và những tiền đạo vô danh như Isagi Yoichi sẽ thử sức trong một khóa huấn luyện sống còn, biến bản thân trở thành những kẻ mang cái tôi to lớn ấy!\nĐỂ MỘT LẦN NỮA HIỆN THỰC HÓA GIẤC MỘNG ĐĂNG QUANG WORLD CUP, NỀN BÓNG ĐÁ NHẬT BẢN PHẢI BỊ KHAI TỬ!!', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (75, 'Văn Học - Yêu Lại Từ Đầu: Nghệ Thuật Trong Các Tác Phẩm Văn Xuôi', 'Triệu Nguyễn Huyền Trang', 20, 8, 2026, '13 x 20 x 1.1', 300.00, 216, 'Bìa mềm', 99000.00, 'Văn Học - Yêu Lại Từ Đầu: Nghệ Thuật Trong Các Tác Phẩm Văn Xuôi\nNhận được sự ủng hộ nhiệt thành từ hàng ngàn bạn trẻ đam mê Văn học, thi ca trên khắp cả nước, phần thứ hai của cuốn sách \n“Văn học - Yêu lại từ đầu”\n với chủ đề \n“Nghệ thuật trong các tác phẩm văn xuôi”\n của tác giả Triệu Nguyễn Huyền Trang đã chính thức ra mắt!\nLà Giảng viên Truyền thông tại Học viện Ngoại giao đồng thời cũng là Nghiên cứu sinh Tiến sĩ tại trường Đại học Toulon (Pháp), tác giả đã vận dụng tinh tế, khéo léo những kiến thức liên ngành và trải nghiệm cá nhân của mình để giúp cho người học xóa bỏ tâm lý e ngại với môn Văn, từ đó khơi gợi khả năng cảm thụ nghệ thuật trong các tác phẩm Văn học một cách tự nhiên.\n10 chương sách trong tác phẩm \n“Văn học - Yêu lại từ đầu: Nghệ thuật trong các tác phẩm văn xuôi”\n không đơn thuần là sự tiếp nối thành công từ tập sách đầu tiên mà còn là bước đột phá với: \n- Những trích đoạn tiêu biểu, nổi trội trong các tác phẩm văn xuôi kinh điển: Không chỉ giúp người học cảm nhận được vẻ đẹp vượt thời gian của các tác phẩm mà còn giúp người học nuôi dưỡng sự tò mò, khả năng sáng tạo và tư duy nhạy bén. Qua đó, người học có thể tự đánh giá được tính nghệ thuật của tác phẩm mà không cần ghi nhớ một các máy móc.\n- Những thuật ngữ chuyên ngành được viết song ngữ: Giúp độc giả thuận tiện trong quá trình tra cứu, khuyến khích độc giả tìm hiểu thêm về khoa học và nghệ thuật từ đó nâng cao khả năng cảm thụ văn học, bài văn phân tích có chiều sâu hơn. Đặc biệt, trong bối cảnh có nhiều sự thay đổi về cách ra đề mới của các kì thi, việc hiểu sâu hơn về văn học là điều vô cùng quan trọng.\n- Những kiến thức về lịch sử, địa lý: Không chỉ cung cấp cho độc giả bối cảnh cần thiết để hiểu sâu sắc hơn về tác phẩm, thấu hiểu thông điệp và những lớp nghĩa mà nhà văn muốn gửi gắm mà còn giúp bạn liên hệ văn học với cuộc sống của chính mình, từ đó tìm thấy những bài học quý giá và ý nghĩa sâu sắc…\nHy vọng rằng bộ sách \n“Văn học - Yêu lại từ đầu”\n sẽ mở ra một không gian văn chương giàu chiều sâu, nơi văn học được đặt trong mối liên hệ bền chặt với đời sống; từ đó khơi dậy và nuôi dưỡng tình yêu văn chương lâu dài không chỉ cho các bạn học sinh, mà còn cả với những bạn đọc yêu thích văn học nói chung.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (76, 'Manifest - Trở Thành “Con Cưng” Của Vũ Trụ', 'Tiên Alien', 20, 9, 2026, '14.5 x 20.5 x 1.8', 300.00, 360, 'Bìa mềm', 165000.00, 'Manifest - Trở Thành “Con Cưng” Của Vũ Trụ\n“Chúng ta không thay đổi thế giới hay làm thế giới tốt đẹp hơn.\nChúng ta thay đổi bản thân, rồi thế giới ta trải nghiệm tốt đẹp hơn.”\nTrong những năm gần đây, “manifest” thường được hiểu đơn giản là việc thu hút những điều mình mong muốn. Tuy nhiên, bản chất của manifest không nằm ở sự mong chờ đời sẽ đúng ý ta bằng những khát khao đơn thuần mà là quá trình hiện thực hóa điều chưa hiển lộ trong thực tại bằng chính khả năng của mình.\nManifest - Trở thành “con cưng” của Vũ trụ\n của tác giả Tiên Alien là cuốn sách giúp bạn tái thiết lại toàn bộ cách nhìn về manifest, đồng thời mở ra một góc tiếp cận rõ ràng hơn đối với khả năng làm chủ số mệnh của con người. \nCuốn sách được chia thành bốn chương, giống như một dòng chảy năng lượng Vũ trụ mát lành nuôi dưỡng hạt giống tâm thức trong bạn, gồm: Gieo hạt - Bén rễ - Nảy mầm - Vươn cao. Mỗi chương tương ứng với một giai đoạn cần thiết để ta đào sâu vào tâm thức, để người đọc nhìn sâu vào chính mình, từ đó đưa ra lựa chọn có ý thức. Qua đó, bạn hiểu rằng manifest không phải là gọi một điều gì đó xa vời đến với mình, mà là quay về nuôi dưỡng tiềm năng sẵn có để trở thành con người mà bạn vốn có thể trở thành.\nBên cạnh đó, \nManifest - Trở thành “con cưng” của Vũ trụ\n còn cung cấp những kiến thức nền tảng về Luật nhân quả, Luật hấp dẫn, các khái niệm về tâm thức và năng lượng..., kết hợp cùng lối viết gần gũi, linh hoạt và dễ tiếp cận, giúp người đọc không chỉ “hiểu” về nghệ thuật manifest, mà còn từng bước ứng dụng nó một cách tự nhiên trong đời sống thường ngày.\nHãy khám phá từng trang sách, để nhận ra bạn sẽ không chỉ học cách manifest để đạt được thành tựu, mà còn có khả năng dung chứa và phát triển nó một cách bền vững.\nBạn sẽ không chỉ tìm thấy đích đến hạnh phúc của cuộc đời, mà còn tận hưởng hành trình ấy với sự tử tế, chính trực, bình an và tự hào về chính mình.\nVà một ngày nào đó nhìn lại, bạn thấy mình đang sống cuộc đời mà bạn từng ao ước.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (77, 'Kiếm Tiền Là Kỹ Năng - Giữ Tiền Là Kỷ Luật - Đầu Tư Là Nghệ Thuật', 'Brian Tracy', 20, 13, 2026, '13 x 20.5 x 1.9', 300.00, 384, 'Bìa mềm', 239000.00, 'Kiếm Tiền Là Kỹ Năng - Giữ Tiền Là Kỷ Luật - Đầu Tư Là Nghệ Thuật\nKiếm tiền là kỹ năng – Giữ tiền là kỷ luật – Đầu tư là nghệ thuật\n là một cuốn sách về tài chính thiết kế nền tảng cho tư duy và hành động của những cá nhân muốn bước vào nhóm 5% thành công nhất.\nTác phẩm tập trung vào ba trụ cột căn bản nhưng thường bị bỏ qua trong hành trình làm giàu: kỹ năng, kỷ luật và nghệ thuật. Kỹ năng kiếm tiền có thể học, kỷ luật giữ tiền có thể rèn luyện, còn đầu tư lĩnh vực tưởng như chỉ dành cho những \"chuyên gia\", – được bóc tách như một nghệ thuật mà bất kỳ ai cũng có thể thực hành nếu hiểu đúng bản chất.\nBrian Tracy dẫn dắt người đọc đi từ những nguyên lý cơ bản nhất: giao tiếp và đàm phán – hai kỹ năng cốt lõi trong mọi mối quan hệ xã hội và kinh doanh. Từ đó, tác giả mở rộng sang các khái niệm nâng cao hơn như khởi nghiệp không cần vốn, tận dụng nguồn lực bên ngoài (OPM – Other People’s Money), gây dựng mô hình kinh doanh, và đặc biệt là phát triển tài chính cá nhân thông qua bất động sản – một trong những kênh tạo tài sản bền vững nhất.\nCuốn sách gồm 7 chương với cấu trúc rõ ràng, dễ tiếp cận:\n- Giao tiếp và đàm phán: Cung cấp các nguyên tắc tâm lý học và ứng xử thực tiễn để thuyết phục người khác, đồng thời hiểu và làm chủ chính mình.\n- Khởi nghiệp: Vì sao cần bắt đầu một doanh nghiệp, và bắt đầu từ đâu nếu không có tiền?\n- Huy động vốn: Hướng dẫn cụ thể cách kêu gọi vốn từ người khác mà không đánh đổi quyền kiểm soát.\n- Truyền thông và bán hàng: Làm thế nào để khách hàng không chỉ nghe thấy bạn – mà còn mua hàng từ bạn?\n- Đầu tư bất động sản: Lộ trình từ con số 0 đến xây dựng đế chế tài sản dựa trên đòn bẩy tài chính.\n- Tiền bạc và triết lý tài chính cá nhân: Xem xét lại tư duy về tiền – từ vai trò công cụ đến đòn bẩy phát triển.\nKhác với các sách tài chính khô khan, giọng văn của Brian Tracy sắc sảo nhưng gần gũi, đậm chất khai mở. Không tô hồng, không phức tạp hóa, cuốn sách làm sáng rõ một điều: thành công tài chính không phải trò may rủi mà là kết quả của tư duy đúng đắn và hành động nhất quán.\nDù bạn đang là sinh viên, nhân viên văn phòng hay nhà sáng lập startup, đây là cuốn sách nên có trong tủ sách nền tảng của mỗi cá nhân muốn vươn lên một cách thông minh và bền vững trong thời đại cạnh tranh toàn cầu.\nThông tin tác giả\nBrian Tracy\n là một trong những chuyên gia hàng đầu thế giới trong lĩnh vực phát triển bản thân, kỹ năng lãnh đạo và kinh doanh. Với hơn 30 năm kinh nghiệm đào tạo cho hàng triệu người tại hơn 80 quốc gia, ông được biết đến như người tiên phong truyền cảm hứng và kiến tạo thay đổi tích cực trong tư duy thành công.\nTừ một người lao động phổ thông không bằng cấp, Brian Tracy đã xây dựng nên một sự nghiệp đáng nể, trở thành CEO của công ty toàn cầu chuyên về đào tạo kỹ năng. Các tác phẩm của ông – tiêu biểu như Maximum Achievement, Eat That Frog, The Psychology of Selling – luôn nằm trong danh sách bán chạy của New York Times và được dịch ra hàng chục ngôn ngữ.\nVới Kiếm tiền là kỹ năng – Giữ tiền là kỷ luật – Đầu tư là nghệ thuật, Brian Tracy tiếp tục củng cố vị thế của mình như một người “đồng hành chiến lược” đáng tin cậy trong hành trình phát triển tài chính cá nhân của bất kỳ ai muốn vươn lên bằng năng lực thật sự.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (78, 'Chiến Thắng Con Quỷ Trong Bạn (Sách tinh gọn)', 'Napoleon Hill', 20, 13, 2026, '9 x 16.5 x 1.8', 300.00, 332, 'Bìa mềm', 139000.00, 'Chiến Thắng Con Quỷ Trong Bạn (Sách tinh gọn)\n“NỖI SỢ HÃI là công cụ của quỷ dữ do con người tạo ra. Sự tự tin vào chính bản thân vừa là vũ khí giúp con người đánh bại quỷ dữ, vừa là công cụ để con người tạo dựng nên một cuộc sống huy hoàng. Và còn nhiều hơn thế nữa. Tự tin còn là mắt xích kết nối con người với những sức mạnh không thể kiểm soát của vũ trụ – những sức mạnh đứng đằng sau những người luôn tin rằng mọi sai lầm và thất bại không là gì khác hơn ngoài những trải nghiệm tạm thời.” - Napoleon Hill\nChiến thắng con quỷ trong bạn\n của Napoleon Hill là cuộc đối thoại tưởng tượng giữa tác giả và “Con quỷ” – biểu tượng của nỗi sợ hãi, sự lười biếng và những thói quen tiêu cực khiến con người thất bại. Qua cuộc trò chuyện, con quỷ thừa nhận rằng hắn kiểm soát 98% nhân loại bằng cách khiến họ “trôi dạt” – sống mà không mục tiêu rõ ràng, thiếu tư duy độc lập và dễ bị ảnh hưởng bởi người khác.\nCuốn sách nhấn mạnh tầm quan trọng của kỷ luật bản thân, suy nghĩ tích cực, kiểm soát cảm xúc và kiên định với mục tiêu. Hill cho rằng chỉ khi con người vượt qua nỗi sợ, làm chủ được chính mình và hành động có ý thức, họ mới có thể thoát khỏi sự kiểm soát của “con quỷ” và đạt được thành công bền vững. Đây là lời cảnh tỉnh mạnh mẽ và sâu sắc về sức mạnh của tư duy độc lập.\nĐặc biệt: Cuốn sách được thiết kế bìa cứng dễ bảo quản, tinh gọn nội dung nhưng vẫn giữ nguyên giá trị cốt lõi, sách bỏ túi giúp bạn mang sách đọc ở bất kỳ đâu.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (79, 'Atomic Habits - Thay Đổi Tí Hon, Hiệu Quả Bất Ngờ (Tái bản năm 2026)', 'James Clear', 20, 7, 2026, 'nan', 300.00, 385, 'Bìa mềm', 151200.00, 'Atomic Habits - Thay Đổi Tí Hon, Hiệu Quả Bất Ngờ (Tái bản năm 2026)\n•  Wall Street Journal Bestseller, USA Today Bestseller, Publisher\'s Weekly Bestseller\n•  Nằm trong Top 20 tựa sách thể loại non-fiction bán chạy và được tìm đọc nhiều nhất của Amazon suốt 40 tuần tính đến tháng 9/2019\nMột thay đổi tí hon có thể biến đổi cuộc đời bạn không?\nHẳn là khó đồng ý với điều đó. Nhưng nếu bạn thay đổi thêm một chút? Một chút nữa? Rồi thêm một chút nữa? Đến một lúc nào đó, bạn phải công nhận rằng cuộc sống của mình đã chuyển biến nhờ vào một thay đổi nhỏ...\nVà đó chính là sức mạnh của thói quen nguyên tử.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (80, 'The Serenity Passport - Khám Phá Nghệ Thuật Sống Cân Bằng Của 30 Nền Văn Hóa', 'Megan C Hayes', 20, 7, 2026, '14.5 x 20 x 0.8', 300.00, 136, 'Bìa mềm', 129000.00, 'The Serenity Passport - Khám Phá Nghệ Thuật Sống Cân Bằng Của 30 Nền Văn Hóa\nDù khác biệt về ngôn ngữ, lịch sử hay lối sống, các nền văn hóa trên thế giới vẫn giao nhau tại một điểm: con người dù ở đâu cũng đi tìm một trạng thái tĩnh lặng bên trong.\nCó nơi gọi đó là sự hòa hợp với thiên nhiên, có nơi xem đó là khả năng cân bằng giữa cá nhân và cộng đồng, có nơi lại nhìn nhận nó như một cách giữ tâm trí sáng rõ giữa những đổi thay. Những cách gọi khác nhau ấy cho thấy hành trình hướng về sự tĩnh tại luôn song hành cùng đời sống con người qua nhiều thời đại.\nNhững buổi trà đạo chậm rãi, thói quen đi bộ giữa rừng cây, những bữa ăn quây quần kéo dài, hay chỉ đơn giản là ngồi yên và không làm gì cả, con người ở nhiều vùng đất đã hình thành nên những thói quen nhỏ để nuôi dưỡng đời sống tinh thần. Chúng không tách rời cuộc sống, mà len vào từng sinh hoạt giản dị, giúp con người giữ được một điểm tựa bên trong giữa những biến động của thế giới bên ngoài.\nThe Serenity Passport\n đã trở thành một “kho tàng” những từ ngữ độc đáo hướng đến cảm giác bình yên mà mọi nền văn hóa đều trân trọng. Tất cả đều phản ánh cách con người luôn nâng niu sự tĩnh tại, dù một mình hay bên nhau.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (81, 'Tư Duy Ra Quyết Định', 'Jeffrey Makoff, Rhoda Makoff', 20, 16, 2026, '13.5 x 21 x 1.4', 300.00, 272, 'Bìa mềm', 185000.00, 'Tư Duy Ra Quyết Định\nBạn đã bao giờ trằn trọc cả đêm chỉ vì một quyết định quan trọng? Càng suy nghĩ lại càng sợ sai, càng do dự lại càng mất cơ hội. Trong công việc và cuộc sống, chúng ta liên tục phải lựa chọn giữa an toàn và rủi ro, tiếp tục hay từ bỏ, ưu tiên điều này hay điều khác khi mọi thứ đều có vẻ cấp bách. Vấn đề không nằm ở việc chúng ta thiếu thông minh, mà ở chỗ thiếu một hệ thống tư duy rõ ràng để ra quyết định. \nTư Duy Ra Quyết Định\n mang đến cách tiếp cận khoa học nhưng thực tế, giúp người đọc xây dựng một quy trình suy nghĩ mạch lạc thay vì cảm tính và hoang mang. Thông qua 10 bí quyết cốt lõi, cuốn sách hướng dẫn bạn nhìn đúng bản chất vấn đề, cân nhắc lựa chọn một cách sáng suốt và đưa ra quyết định mà bản thân có thể tin tưởng. Tác giả phân tích cách những người thành công và các bậc hiền triết trong lịch sử đã đứng trước lựa chọn khó khăn ra sao từ đó đúc kết thành những nguyên tắc đơn giản nhưng mạnh mẽ, có thể áp dụng ngay vào đời sống hiện đại. Khi có tư duy ra quyết định đúng đắn, bạn sẽ không còn mắc kẹt trong vòng lặp do dự và sợ sai. Bạn suy nghĩ ít hơn nhưng hiệu quả hơn, giữ năng lượng cho những mục tiêu lớn và từng ngày đưa ra những lựa chọn hợp lý, tự tin và bền vững.\nNội dung nổi bật của sách\n10 nguyên tắc nền tảng giúp ra quyết định có hệ thống\nCách thoát khỏi trạng thái bối rối, phân vân và trì hoãn\nPhân tích tư duy quyết định của người thành công và danh nhân lịch sử\nPhương pháp suy nghĩ tinh gọn nhưng vẫn đảm bảo độ chính xác\nỨng dụng trực tiếp vào công việc, tài chính và các lựa chọn cá nhân\nSách dành cho ai?\nNgười thường xuyên phải đưa ra quyết định quan trọng trong công việc\nNgười trẻ đang tìm định hướng và muốn giảm bớt loay hoay, do dự\nNhà quản lý, lãnh đạo cần tư duy lựa chọn rõ ràng và nhất quán\nBất kỳ ai muốn sống chủ động, tự tin và ít hối tiếc hơn', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (82, 'Triết Lý Cổ Nhân', 'Dương Thu Ái, Triệu Trí Hải', 20, 16, 2026, '13 x 19 x 1.7', 300.00, 338, 'Bìa mềm', 195000.00, 'Triết Lý Cổ Nhân\n“Triết Lý Cổ Nhân”\n là tuyển tập tinh túy những tư tưởng nền tảng của bốn bậc thánh hiền phương Đông: Lão Tử, Trang Tử, Khổng Tử và Mạnh Tử – đại diện cho hai dòng tư tưởng chủ đạo: Đạo gia và Nho gia. Cuốn sách không chỉ là bản tập hợp những lời dạy kinh điển, mà còn là cánh cửa đưa người đọc tiếp cận với hệ thống triết học Đông phương cổ đại – sâu sắc, trừu tượng nhưng vẫn gắn bó mật thiết với đời sống cá nhân và xã hội hiện đại.\nNội dung được chia thành ba phần lớn:\n- Triết lý đạo đức: Đặt con người vào trung tâm với niềm tin rằng ai cũng có sẵn lương tri và khả năng hướng thiện. Triết lý này phản ánh tư tưởng nhân bản sâu sắc: môi trường có thể làm tha hóa bản tính, nhưng bản chất con người luôn có mầm thiện – điều cần là đánh thức và dưỡng nuôi.\n- Triết lý chính trị – xã hội: Khác với tư tưởng pháp trị hay kỹ trị, cổ nhân đề cao đạo trị – lấy nhân nghĩa làm gốc, coi lòng thương dân là nền tảng của một quốc gia vững bền. Từ đó đặt ra các nguyên tắc về phân chia công bằng tài nguyên, thực thi chính nghĩa, và đạo lý “chính danh” trong quản trị.\n- Triết lý giáo dục: Hướng đến việc rèn luyện nội tâm, tu dưỡng trí tuệ và hình thành nhân cách từ gốc. Trong đó, vai trò của người thầy được xem như người dẫn đường về đạo lý chứ không chỉ truyền đạt tri thức.\nSách được biên soạn với cấu trúc rõ ràng, dễ tra cứu, mỗi đoạn đều có nguyên văn và phần dịch nghĩa kèm chú thích, giúp người đọc từ phổ thông đến nghiên cứu đều có thể tiếp cận. Những trích đoạn từ Đạo Đức Kinh, Trang Tử Nam Hoa Kinh, Luận Ngữ, Mạnh Tử không chỉ chứa đựng minh triết sâu xa, mà còn mang tính thực tiễn khi được đặt vào bối cảnh giáo dục, chính trị, ứng xử xã hội hay đạo đức cá nhân.\nVới lối trình bày mạch lạc, ngôn ngữ phổ thông nhưng không làm mất đi chiều sâu của tư tưởng cổ, \n“Triết Lý Cổ Nhân”\n là nhịp cầu nối giữa cổ điển và hiện đại, giữa Đông phương và thế giới đương đại đang đi tìm giá trị bền vững.\nĐộc giả tiềm năng:\n- Người học và yêu thích triết học phương Đông.\n- Giáo viên, giảng viên triết học, đạo đức học, lịch sử tư tưởng.\n- Nhà quản trị tìm kiếm nền tảng minh triết ứng xử và lãnh đạo.\n- Phụ huynh và học sinh quan tâm đến giáo dục đạo đức truyền thống.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (83, 'Hustle Thế Hệ Mới - Năng Suất Nhưng Không Kiệt Sức', 'Emily M. Austen', 20, 1, 2025, '13 x 19 x 1.4', 300.00, 280, 'Bìa mềm', 179000.00, 'Hustle Thế Hệ Mới - Năng Suất Nhưng Không Kiệt Sức\nTrong một môi trường làm việc ngày càng đòi hỏi tốc độ và hiệu suất, nhiều người tin rằng làm việc nhiều hơn là con đường duy nhất để tiến lên. Nhưng thực tế lại cho thấy điều ngược lại: càng kéo dài thời gian làm việc, hiệu quả càng suy giảm, trong khi căng thẳng và kiệt sức không ngừng gia tăng.\nLàm thế nào để đạt được hiệu quả cao hơn, nhưng ít áp lực hơn?\nCuốn sách \nHustle thế hệ mới - Năng suất nhưng không kiệt sức\n mang đến một góc nhìn thực tế và hiện đại về năng suất, nhấn mạnh rằng làm việc hiệu quả dựa trên ưu tiên và năng lượng thực sự tốt hơn là cố ép bản thân làm thật nhiều việc.\nVới 10 bài học ngắn gọn, thực tế, cuốn sách \nHustle thế hệ mới - Năng suất nhưng không kiệt sức\n hướng dẫn bạn thiết kế lại cách làm việc và sinh hoạt theo hướng bền vững - phù hợp với nhịp sống hiện đại nhưng không đánh đổi sức khỏe tinh thần.\n- Định nghĩa lại năng suất: Năng suất không phải là làm càng nhiều việc càng tốt, mà là làm đúng việc, vào đúng thời điểm, với mức năng lượng phù hợp.\n- Quản lý năng lượng thay vì chỉ quản lý thời gian: Hiểu khi nào bạn làm việc hiệu quả nhất để phân bổ công việc hợp lý.\n- Thoát khỏi “bẫy bận rộn”: Nhận diện và loại bỏ những hoạt động khiến bạn trông có vẻ bận rộn nhưng không tạo ra giá trị thực.\n- Ưu tiên và đơn nhiệm: Tập trung hoàn toàn vào một việc quan trọng thay vì đa nhiệm gây phân tán.\n- Thiết lập ranh giới lành mạnh: Học cách nói “không” để bảo vệ thời gian, sự tập trung và sức khỏe tinh thần.\n- Xây dựng hệ thống làm việc bền vững: Thay đổi nhỏ, lặp lại đều đặn để tạo ra kết quả dài hạn, không phụ thuộc vào động lực nhất thời.\nĐiểm đặc biệt của \nHustle thế hệ mới - Năng suất nhưng không kiệt sức\n nằm ở giọng văn gần gũi, thực tế và giàu tính ứng dụng. Mỗi bài học đều đi kèm những gợi ý cụ thể, dễ thực hành, giúp người đọc từng bước tái thiết cách họ làm việc, ra quyết định và nhìn nhận thành công. Không hứa hẹn những thay đổi tức thì, cuốn sách hướng đến một sự chuyển hóa bền vững: sống và làm việc hiệu quả hơn, ít căng thẳng hơn và phù hợp hơn với mỗi cá nhân.\nNếu bạn đang tìm kiếm một phương pháp để vừa đạt hiệu quả cao trong công việc, vừa giữ được sự cân bằng và bình an trong cuộc sống, \nHustle thế hệ mới - Năng suất nhưng không kiệt sức\n chính là cuốn sách nên đọc - không phải để làm nhiều hơn, mà để sống và làm việc thông minh hơn.\nThông tin tác giả\nEmily M. Austen\n là nhà sáng lập kiêm CEO của EMERGE, một công ty PR từng đoạt nhiều giải thưởng tại London, hợp tác với nhiều thương hiệu toàn cầu như Huel, Spanx, Red Bull… Bà từng là giảng viên khách mời tại Đại học Harvard và được ghi danh trong ấn phẩm 300 Years of Leadership and Innovation.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (84, 'Làm Chủ Cảm Xúc, Làm Chủ Cuộc Đời', 'Bàng Lệ Quyên', 20, 15, 2026, '14.5 x 20.5 x 3', 300.00, 616, 'Bìa mềm', 200000.00, 'Làm Chủ Cảm Xúc, Làm Chủ Cuộc Đời\nMột nhà triết học từng nói: \"Bạn là chủ nhân thực sự của tâm thế của mình.\"\nCác nhà tâm lí học hiện đại đã chứng minh được rằng, tâm thế quyết định cảm xúc của một người, mà cảm xúc lại quyết định cuộc đời của người đó. Cảm xúc bắt nguồn từ tâm lí, nó chi phối suy nghĩ và phán đoán của con người, từ đó quyết định hành vi của con người, ảnh hưởng đến cuộc sống của con người.\nKhi tâm trạng tốt, bạn nhìn gì cũng thây ưng mắt, còn khi tâm trạng không tốt, cho dù trước mắt là sơn hào hải vị cũng nuốt không trôi. Chúng ta có thể nhìn thấy sức ảnh hưởng của tâm thế và cảm xúc, mà thành công và hạnh phúc luôn thuộc về những người giỏi kiểm soát tâm thế và cảm xúc của mình.\nNhững người giỏi điều chỉnh tâm thế và kiểm soát cảm xúc mới có thể đi đến thành công và sống một cuộc đời vui vẻ.\nCuốn sách \n\"Làm Chủ Cảm Xúc, Làm Chủ Cuộc Đời\"\n giải thích một cách có hệ thống về các nguyên tắc, phương pháp và ứng dụng thực tế của việc làm chủ cảm xúc. Đặc biệt, cuốn sách diễn giải một cách toàn diện, chuyên sâu và có hệ thống về những chỉ dẫn để loại bỏ cảm xúc tiêu cực, từ đó giúp chúng ta kiểm soát thành công tâm thế và cảm xúc của mình, mở một lối thoát cho những người đang trong trạng thái tiêu cực, giúp họ trở lại cuộc sống tích cực và lạc quan.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (85, '\"Ăn Dặm\" Tiếng Anh - Perfect English Conversation - Tất Tần Tật Về Hội Thoại Tiếng Anh Thông Dụng', 'Đang cập nhật', 21, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 329000.00, 'Đúng như tên gọi \n\"Ăn Dặm\" Tiếng Anh\n của bộ sách, \nPerfect English Conversation\n tập trung vào các đoạn hội thoại đơn giản dành cho người mới bắt đầu làm quen với tiếng Anh. Cuốn sách bao gồm 307 bài học, được chia thành 25 chủ điểm gần gũi, quen thuộc với cuộc sống thường ngày như: cách chào hỏi, cách hỏi đường, trao đổi khi đi mua sắm và bán hàng, chia sẻ về sở thích và công việc, thậm chí là cả ngỏ lời làm quen và cầu hôn. Với cách tiếp cận đơn giản và dễ hiểu, kèm hình minh họa sinh động, cuốn sách sẽ giúp người học dễ dàng nắm bắt được các mẫu câu hội thoại thông dụng để có thể nhanh chóng học tập và ứng dụng vào cuộc sống.\n\n\nĐối tượng:\n\n\n- \nPerfect English Conversation\n phù hợp với học sinh, sinh viên và người đi làm có nhu cầu muốn nhanh chóng thành thạo tiếng Anh giao tiếp để sử dụng trong các tình huống thông thường trong cuộc sống.\n\n\nƯu điểm nổi bật:\n\n\n- Về nội dung\n\n\nCuốn sách cung cấp bài học theo trình tự phát triển về mặt thời gian: Làm quen à Đi lại à Mua sắm à Giao tiếp trong học tập và công việc à Ngỏ lời làm quen à Kết hôn à Sắm sửa nhà cửa è giúp người học dễ dàng hình dung cấu trúc của sách, tìm kiếm những chủ đề phù hợp với mục đích sử dụng\n\n\nSử dụng những mẫu câu đơn giản và từ vựng thông dụng giúp người học dễ dàng ghi nhớ và vận dụng kiến thức ngay sau khi học\n\n\n- Về hình thức\n\n\nSách được thiết kế đẹp, hiện đại, thân thiện với người dùng, giúp người học có thể hiểu bài và học các kiến thức mới dễ dàng hơn.\n\n\nHình minh họa bắt mắt, in màu đẹp, giúp việc học tập đạt hiệu quả tốt hơn.\n\n\nCác bài học có nội dung ngắn gọn, mang tính ứng dụng cao, nhờ vậy người đọc có thể nhanh chóng hoàn thành bài học mà không mất nhiều thời gian.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (86, '\"Ăn Dặm\" Tiếng Anh - Perfect English Vocabulary - Tất Tần Tật Về Từ Vựng Tiếng Anh \"Gen Z\"', 'Đang cập nhật', 21, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 249000.00, 'Perfect English Vocabulary\n gồm 2 phần chính: từ đồng nghĩa (4 section) và từ vựng theo chủ đề (1 section). Ở phần từ đồng nghĩa, cuốn sách cung cấp các từ hoặc cụm từ mang nghĩa giống hoặc gần giống nhau, có thể sử dụng thay thế cho nhau trong cùng ngữ cảnh. Mỗi section cụ thể của phần này sẽ đi kèm với bài tập thực hành chọn từ mang nghĩa khác với những từ còn lại nhằm mục đích ôn tập từ vựng. Phần từ vựng theo chủ đề sẽ cung cấp các từ và cụm từ quan trọng thuộc 18 chủ đề đa dạng về nhiều lĩnh vực trong cuộc sống (giáo dục, công nghệ, y tế,…). Cuối phần này sẽ cung cấp bài tập yêu cầu người học chọn từ hoặc cụm từ phù hợp nhất để hoàn thành đoạn văn thông qua ngữ cảnh cụ thể.\n\n\nƯu điểm nổi bật:\n\n\n- Về nội dung\n\n\nChọn lọc từ vựng kỹ càng\n\n\nBổ sung nội dung đối với những phần cần lưu ý thêm\n\n\nGiải thích nghĩa của các từ/cụm từ đặc biệt\n\n\n- Về hình thức\n\n\nThiết kế đẹp mắt, hiện đại\n\n\nIn màu\n\n\nXếp bố cục rất khoa học, chia rõ từng phần\n\n\nMinh họa bằng tranh sống động\n\n\n- Về tính ứng dụng\n\n\nCuốn sách tích hợp cả phần bài tập để người học dễ dàng ôn tập lại để củng cố kiến thức.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-25 13:23:56', 1);
INSERT INTO `books` VALUES (87, '35 Đề Thi Thử Kỳ Thi Tốt Nghiệp THPT Môn Tiếng Anh', 'Đang cập nhật', 21, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 160000.00, 'Cuốn sách 35 đề thi thử kỳ thi tốt nghiệp THPT môn Tiếng Anh không chỉ là một tài liệu tham khảo cho học sinh mà còn là nguồn hỗ trợ đắc lực cho các giáo viên trong việc thiết kế bài giảng, xây dựng kế hoạch ôn tập, và định hướng cho học sinh theo đúng trọng tâm đề thi.\n\n\nĐiểm đặc biệt của cuốn sách:\n  \n\n\nĐề thi thử bám sát với cấu trúc đề minh họa của Bộ Giáo dục\n  \nCung cấp bảng từ mới hỗ trợ học từ vựng\n  \nĐáp án kèm cả phần dịch nghĩa từng câu và giải thích chi tiết.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (88, '4000 Từ Vựng Tiếng Anh Thiết Yếu - Tập 1', 'Đang cập nhật', 21, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 120000.00, '4000 Từ Vựng Tiếng Anh Thiết Yếu\n là một bộ sách gồm 3 tập cung cấp cho người học 4000 từ vựng thiết yếu. Mỗi tập gồm 60 unit, chứa khoảng 1200 – 1300 từ khác nhau. Mỗi unit có khoảng 20 – 25 từ vựng mới để sử dụng trong đời sống hằng ngày.\n\n\nVới mỗi mục từ, bộ sách đều cung cấp phiên âm chi tiết, hình ảnh minh họa, cùng các ví dụ giúp người học tiếp thu từ vựng mới một cách nhanh chóng và hiệu quả. Đồng thời, sách còn có những bài tập thực hành nhằm giúp quá trình ghi nhớ từ vựng mới của bạn trở nên dễ dàng hơn.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (89, '4000 Từ Vựng Tiếng Anh Thiết Yếu - Tập 2', 'Đang cập nhật', 21, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 120000.00, '4000 Từ Vựng Tiếng Anh Thiết Yếu\n là một bộ sách gồm 3 tập cung cấp cho người học 4000 từ vựng thiết yếu. Mỗi tập gồm 60 unit, chứa khoảng 1200 – 1300 từ khác nhau. Mỗi unit có khoảng 20 – 25 từ vựng mới để sử dụng trong đời sống hằng ngày.\n\n\nVới mỗi mục từ, bộ sách đều cung cấp phiên âm chi tiết, hình ảnh minh họa, cùng các ví dụ giúp người học tiếp thu từ vựng mới một cách nhanh chóng và hiệu quả. Đồng thời, sách còn có những bài tập thực hành nhằm giúp quá trình ghi nhớ từ vựng mới của bạn trở nên dễ dàng hơn.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (90, '55 Bộ Đề Tiếng Việt Lớp 2', 'Đang cập nhật', 21, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 70000.00, 'Cuốn sách 55 BỘ ĐỀ TIẾNG VIỆT 2 được biên soạn căn cứ trên cơ sở chương trình giáo dục phổ thông mới của Bộ Giáo dục và Đào tạo với những mục đích chính sau đây: giúp giáo viên có thêm tài liệu tham khảo hoặc hướng dẫn học sinh học tập; giúp phụ huynh học sinh có thêm tài liệu để bổ trợ, hướng dẫn con, em, cháu học tập; giúp học sinh có thêm bài tập để rèn luyện kiến thức và làm tốt hơn các bài tập tại lớp, các bài thi học kì môn Tiếng Việt.\n\n\nMặc dù tác giả đã học hỏi, nghiên cứu nhiều tài liệu để biên soạn nhưng quyển sách này khó tránh khỏi những thiếu sót. Do đó, tác giả rất mong đón nhận những ý kiến đóng góp của các quý thầy cô giáo, các bậc phụ huynh học sinh và bạn đọc trong quá trình sử dụng sách.', 1, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:51:34', 1);
INSERT INTO `books` VALUES (91, '72 Đề Bài Tập Nâng Cao Tiếng Việt Lớp 2', 'Đang cập nhật', 21, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 110000.00, 'Cuốn sách 72 ĐỀ BÀI TẬP NÂNG CAO TIẾNG VIỆT 2 được biên soạn trên cơ sở chương trình giáo dục phổ thông mới của Bộ Giáo dục và Đào tạo với những mục đích chính sau đây: giúp giáo viên có thêm tài liệu tham khảo hoặc bổ trợ học sinh học tập; giúp phụ huynh học sinh có thêm tài liệu để bổ trợ, hướng dẫn con, em, cháu học tập; giúp học sinh có thêm những đề bài tập để rèn luyện kiến thức và làm tốt hơn các bài kiểm tra định kì, các bài thi học kì môn Tiếng Việt.\n\n\nMặc dù tác giả đã học hỏi, nghiên cứu nhiều tài liệu để biên soạn nhưng quyển sách này khó tránh khỏi những thiếu sót. Do đó, tác giả rất mong đón nhận những ý kiến đóng góp của các quý thầy cô giáo, các bậc phụ huynh học sinh và bạn đọc trong quá trình sử dụng sách.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (92, 'ABC TOEIC - Listening Comprehension (Revised & Updated) (Kèm Scripts & Answer key, CD)', 'Đang cập nhật', 21, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 288000.00, 'ABC TOEIC - Listening Comprehension (Revised & Updated)\n\n\nWell begun is half done\n\n\nABC TOEIC Listening Comprehension\n and \nABC TOEIC Reading Comprehension\n have been written for beginners whose ultimate aim is to take the TOEIC test.\n\n\nBefore you start using this set of books, I would like to remind you that TOEIC is not the kind of general English you have so far been familiar with. Most TOEIC-related materials have special features in terms of their question format and business-oriented contexts. You should, therefore, familiarize yourself with the structure of the test and master some basic strategies to be able to achieve your goal.\n\n\nABC TOEIC Listening Comprehension new edition\n is based on the updated TOEIC test version to meet your demand. Firstly, all the chapters have been arranged based on the current structure of the TOEIC test. Secondly, the most common questions coupled with vocabulary and structures that are essentially useful are presented in detail. Finally, practical test-taking strategies plus a wide range of practice activities in the book will certainly provide you with fundamental input into your actual test.\n\n\nABC TOEIC Listening Comprehension\n can be used in class with the assistance of an instructor or for self-study.\n\n\nHopefully, you will find this book truly practical and helpful. As the saying goes “Well begun is half done”, you are actually having a good beginning with the assistance of this series. Do believe that you will achieve your expected goal soon.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (93, 'Access Grade 7 Studen\'s Book', 'Đang cập nhật', 21, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 204000.00, 'Access Grade 7 Studen\'s Book', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (94, 'Access Grade 7 Workbook', 'Đang cập nhật', 21, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 107000.00, 'Access Grade 7 Workbook', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (95, '9h Ta Hỏi', 'Đang cập nhật', 22, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 89000.00, '9h ta hỏi\n là một cuốn sách nhỏ, dễ mang theo, tiện tra cứu. Trong sách là 100 mục từ dễ bị viết sai, nói sai trong tiếng Việt. Mong rằng với tập sách nhỏ này, các độc giả có thể hiểu sâu hơn về tiếng Việt, nói đúng hơn, viết chuẩn hơn, hiểu sâu sắc hơn về tiếng Việt.\n\n\nNội dung sách gồm những câu ngắn gọn, đi trực tiếp vào vấn đề: Từ nào viết đúng, từ nào viết sai, kèm theo hình minh họa do chính kiến và cò làm người mẫu. Tin rằng, quyển sách sẽ tiếp thêm cho bạn đọc “mười ngàn thành công lực” để chinh phục thành công kho tàng chính tả cực kì thú vị này.\n  \n\n\n““Tiếng ta còn, nước ta còn”. Không ai có thể ngăn cấm, cũng không thể ngăn cản sự sáng tạo và phát triển của ngôn ngữ theo biến thiên của dòng thời gian và sự biến đổi của nền văn minh. Song, tựa như cây muốn lớn lên thật cao, vươn ra thật xa, tỏa bóng thật xanh, thì ta cần gìn giữ, vun vén và chăm bón cho cái gốc thật chắc và cắm rễ thật sâu. Mọi sự biến hóa không thể tách rời khỏi nguồn cội và tiếng Việt cũng không nằm ngoài chân lý ấy.\n  \n\n\nTrong vô số những nhánh rễ chằng chịt, chính tả là một bộ rễ quan trọng, nhưng lại bị nhiều người cho là yếu tố phụ họa. Vừa hay, cuốn sách này là một chiếc giàn bẻ thẳng quan điểm sai lầm ấy một cách nhẹ nhàng, thi thú.” \n\n\n(Lời tựa của Nguyễn Hiền - Biên tập viên chuyên trang Tầm Chương Trích Cú)\n\n\n\n\nThông tin tác giả\n\n\n\n\nLê Trọng Nghĩa\n là Kỹ sư Trí tuệ nhân tạo, Nhà sáng lập kiêm chủ nghiệm tổ chức Tiếng Việt giàu đẹp, Trưởng ban tổ chức dự án Ngày Tôn vinh tiếng Việt.\n  \n\n\nVới niềm đam mê tìm hiểu ngôn ngữ mẹ đẻ, Trọng Nghĩa đã có nhiều đóng góp trong việc giữ gìn và phát huy vẻ đẹp của tiếng Việt. Trong đó, Ngày Tôn vinh tiếng Việt lần đầu tiên do anh đề xuất đã được Chính phủ chính thức công nhận vào năm 2022, đây là cột mốc thường niên nhắc nhở cộng đồng về giá trị và sự giàu đẹp của ngôn ngữ quê nhà.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (96, 'Có Chuyến Đi Dài, Có Chuyện Chúng Ta (Tặng kèm postcard lãng tử)', 'Đang cập nhật', 22, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 150000.00, 'Có Chuyến Đi Dài, Có Chuyện Chúng Ta\n\n\nCaro Concept \n– một dự án tâm huyết được tạo ra với ý tưởng lồng ghép nghệ thuật (hình ảnh, trang vẽ…) với những chia sẻ thường nhật – thật nhất, đời nhất vào từng trang văn chứa đầy cảm hứng và đam mê. Mỗi bài viết là mỗi câu chuyện cuộc đời thú vị và riêng biệt, mỗi hình ảnh là mỗi dấu ấn về những hành trình và kỷ niệm đã qua. Cuốn sách là những câu chuyện giản đơn chứa đựng bao ý niệm sâu sắc về cuộc đời, suy tư của những con người “đầu gối trên mây, chân chạm dưới đất”.\n\n\nGửi thanh xuân của chúng ta,\nGửi tháng năm phiêu du đi tìm hạnh phúc,\nGửi cho người luôn bên tôi ở mỗi chặng hành trình,\nVà gửi cho riêng tôi\ncho những khát khao đi hết trời cao biên dày…', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (97, 'Hành Trình Người Viết - Cấu Trúc Thần Thoại Kinh Điển Trong Sáng Tác (Ấn bản kỷ niệm 25 năm)', 'Đang cập nhật', 22, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 295200.00, '“Một trong những quyển sách về nghề viết hay nhất mọi thời đại.” (James Clear, tác giả quyển Atomic Habits)\n\n\nHành Trình Người Viết\n trình bày một phương pháp kể chuyện gồm mười hai bước rất chi tiết, dựa trên thần thoại cổ đại. Trước đây, Joseph Campbell cũng đã phát hiện những câu chuyện thần thoại đều theo một hình thức chung về cốt truyện. Phương pháp của Christopher Vogler đã áp dụng những phát hiện này của Campbell vào cách kể chuyện hiện đại.\n  \n\n\nQuyển sách sẽ chỉ ra: Hành trình Anh Hùng thật ra là sự tái diễn giải theo cách mới mẻ hơn về những hình mẫu từ thời cổ đại khắc họa cách mà các nhân vật, trải dài từ con người tầm thường, cho đến thánh thần, vua chúa, hay siêu anh hùng, đương đầu với khó khăn, đối đầu với những thế lực chết chóc, hủy diệt không gì cản nổi. Như trong Biệt Đội Siêu Anh Hùng, Thanos đã quét sạch phân nửa dân số vũ trụ chỉ với một cái búng tay. Hay như trong Trò Chơi Vương Quyền, khi Dạ Đế dẫn binh đoàn thây ma kinh hoàng xâm chiếm lục địa. Sau cùng thì cái chết luôn luôn chiến thắng, chúng là kẻ thù kinh hoàng bậc nhất, nhưng các câu chuyện luôn ẩn chứa niềm tin rằng loài người là những chiến binh ngoan cường chẳng kém, và đôi lúc họ có thể xoay chuyển cục diện, trở thành Anh Hùng trong thời khắc huy hoàng.\n  \n\n\nThông tin tác giả\n\n\n\n\nChristopher Vogler\n (1949)\n\n\nLà một trong những nhà tư vấn câu chuyện hàng đầu của Hollywood, từng cộng tác với những hãng phim lớn như 20th Century Fox, Walt Disney, Paramount.\n  \n\n\nTham gia phát triển kịch bản nhiều phim hoạt hình nổi tiếng của Disney như Aladdin, The Lion King…\n  \n\n\nLà chủ tịch của Storytech, một công ty tư vấn, đánh giá kịch bản, tiểu thuyết và ý tưởng, giúp các nhà văn, nhà sản xuất và giám đốc hãng phim định hình dự án.\n\n\n\nDịch giả Trần Minh (1985)\n\n\nNhà sáng lập Bột Creative Hub, biên kịch, dịch giả, tác giả sách, nhà báo.\n\n\nCác tác phẩm tiêu biểu:\n\n\n• Mike Tyson – Sự Thật Trần Trụi (dịch năm 2017), Cristiano & Leo – Khổ Luyện & Thiên Tài (dịch năm 2020), Vẫy Vùng Giữa Vũng Lầy (dịch năm 2021), Lưỡi Lam Lẳng Lơ (dịch năm 2022)…\n\n\n• Phim Tiệc Trăng Máu (viết năm 2020), phim Mai (viết năm 2024)…\n\n\n• Sài Gòn Hay Ta! (Xuất bản cùng Thăng Fly năm 2022).', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (98, 'Mỗi Từ Là Một Chú Chim Đang Chờ Ta Dạy Hót', 'Đang cập nhật', 22, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 160000.00, 'Vì sao tên gọi “Cleopatra” không được phép sử dụng ở Iceland? Vì sao đồng hồ “nói chuyện” với người Nahua ở Mexico? Và nếu như chúng ta là những gì mà chúng ta ăn, thì có phải chúng ta cũng là những gì mà chúng ta nói không? Đó chỉ là một vài câu hỏi mà Daniel Tammet sẽ giải đáp trong tuyển tập các bài viết rất cuốn hút này, trong đó anh sẽ cùng chúng ta tìm hiểu những khía cạnh tinh tế và sức mạnh vô cùng của ngôn ngữ con người. Từ nghệ thuật dịch cho đến tính trữ tình đáng ngạc nhiên trong ngôn ngữ ký hiệu, cuốn sách \nMỗi từ là một chú chim đang chờ ta dạy hót\n là một hành trình lý thú xuyên qua thế giới của từ ngữ, chữ viết, những câu chuyện và ý nghĩa, đồng thời cũng là một bằng chứng tuyệt vời cho tài năng văn chương và đa ngôn ngữ xuất sắc của Tammet.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (99, 'Mỹ Học Của Nguyễn Du', 'Đang cập nhật', 22, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 80000.00, 'Nguyễn Du (1766 – 1820), tự là Tố Như, hiệu là Thanh Hiên. Ông là nhà thơ, nhà văn hóa sống vào thời Lê mạt – Nguyễn sơ của lịch sử Việt Nam. Trong khoảng thời gian làm quan và đi sứ sang Trung Quốc, ông đã sáng tác nhiều tác phẩm được viết bằng chữ Nôm và chữ Hán. Các tác phẩm nổi bật của ông gồm: Bắc hành tạp lục, Nam trung tạp ngâm,Thanh hiên thi tập,Văn tế thập loại chúng sinh, Truyện Kiều,… Năm 2013, Nguyễn Du được UNESCO công nhận là Danh nhân Văn hóa thế giới.\n\n\nCuốn sách \nMỹ học của Nguyễn Du\n là một công trình nghiên cứu của giáo sư Lê Ngọc Trà, về nhận thức và quan niệm thẩm mỹ của Nguyễn Du thông qua Truyện Kiều và các sáng tác khác.\n\n\n“Ði chệch ra khỏi đại lộ của nền văn học “tải đạo”, rẽ sang con đường đến với sáng tác như một hành động quan sát, nghiền ngẫm, chiêm nghiệm, giãi bày mà đồng thời vẫn kế thừa được tính quan niệm, chất triết lí của văn chương truyền thống – đó là thiên tài đột xuất của Nguyễn Du, khiến Nguyễn Du trở thành nhà văn “kiểu mới” và Truyện Kiều về phương diện này rất gần với tư duy nghệ thuật hiện đại. Cao Bá Quát quả là hết sức sắc sảo và có lý khi nhận xét rằng: “Kim Vân Kiều là tiếng nói ‘hiểu đời’. Hoa Tiên là tiếng nói ‘răn đời’ vậy”.\n  \n\n\nBây giờ thì chúng ta mới hiểu vì sao Nguyễn Du lại viết:\n  \n\n\nLời quê chắp nhặt dông dài\n  \n\n\nMua vui cũng được một vài trống canh.\n  \n\n\n(Truyện Kiều)\n  \n\n\nCái chính đâu phải là “mua vui”. Cái chính là sự khiêm nhường. Cái chính nữa là khước từ vai trò người răn dạy, chỉ làm người kể chuyện, giãi bày, còn phán xét ra sao dành toàn quyền cho người đọc.\n  \n\n\nPhải chăng vì vậy mà mãi hàng trăm năm nay xung quanh Truyện Kiều, Thúy Kiều và cả Nguyễn Du, những cuộc tranh luận, những đánh giá khác nhau vẫn đang tiếp diễn”.\n  \n\n\n— Trích tác phẩm —', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (100, 'Nghệ Thuật Nói Lái Qua Ngôn Ngữ Dân Gian Nam Bộ', 'Đang cập nhật', 22, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 85000.00, 'Nói lái để vui chơi, để tạo tiếng cười râm ran trong bàn tiệc, lúc nghỉ ngơi, khi làm việc ở khắp nơi, trừ nơi cúng bái tôn nghiêm. Nói lái là hình thức chơi chữ đã có lâu đời trong dân gian. Trò chơi này có tính cách tự phát do cách nói nhanh mà thành ra lộn lời. Giáo sư Lê Ngọc Trụ trong “Tầm nguyên tự điển Việt Nam” cho rằng nói lái chính là lối phiên thiết dùng trong tự điển Tàu để đọc từ mới. Vì vậy trò chơi dân gian này theo qui luật hệ thống chặt chẽ.\n\n\nNhìn lại, chúng ta thấy lối nói lái của Nam bộ và lối phiên thiết giống nhau. Trong lúc đó, lối lái bằng cách đổi dấu và đảo lộn thứ tự lúc đọc của miền Bắc thì không giống lối phiên thiết chút nào.\n  \n\n\nHiện nay, hiện tượng nói lái đã tạo thành thói quen của một số người Nam bộ vì đã tạo ra một số từ mới trong mảng ngôn ngữ bình dân.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (101, 'Sanctify - Tập 1', 'Đang cập nhật', 22, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 109000.00, 'Khi đang chán chường với công việc của mình và muốn đổi nghề, thầy trừ tà Lance Hunter lại bị cuốn vào một vụ án phức tạp. Anh đồng hành cùng cảnh sát Gilbert và bắt đầu lật lại thảm án xảy ra nhiều năm về trước tại trại trẻ mồ côi, truy tìm dấu vết của những kẻ sa ngã, The Fallen.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (102, 'Sanctify - Tập 3', 'Đang cập nhật', 22, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 109000.00, 'Khi đang chán chường với công việc của mình và muốn đổi nghề, thầy trừ tà Lance Hunter lại bị cuốn vào một vụ án phức tạp. Anh đồng hành cùng cảnh sát Gilbert và bắt đầu lật lại thảm án xảy ra nhiều năm về trước tại trại trẻ mồ côi, truy tìm dấu vết của những kẻ sa ngã, The Fallen.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (103, 'Sổ Tay Sửa Lỗi Hành Văn (Tái bản năm 2021)', 'Đang cập nhật', 22, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 48000.00, 'Sổ Tay Sửa Lỗi Hành Văn (Tái bản năm 2021)\n\n\nKhi nói đến nhiệm vụ \"giữ gìn sự trong sáng của tiếng Việt\", khá nhiều người trong chúng ta thường nghĩ trước tiên đến việc thay thế những từ \"Hán-Việt\" bằng những từ \"thuần Việt\", mà ít khi nghĩ đến việc tìm cách làm sao cho câu văn được đúng mẹo luật, được trong sáng và chững chạc, không què cụt hay ngô nghê như văn một người ngoại quốc.\n\n\n...Ta có thể nghe thấy ở khắp nơi những lời than phiền, chê trách nặng lời về tình trạng yếu kém trong cách hành văn của những bài báo, những cuốn sách, những bài nói được truyền đi từ các đài phát thanh và truyền thanh, truyền hình. Những câu văn \"bất thành cú\", những lỗi thô bạo về lô-gích, những từ ngữ dùng sai nghĩa hay không đúng chỗ, đều có thể gặp trong bất cứ lĩnh vực hoạt động nào.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (104, 'Sổ Tay Sửa Lỗi Hành Văn: Lỗi Ngữ Pháp Trong Câu Có Trạng Ngữ Mở Đầu (Tái bản năm 2024)', 'Đang cập nhật', 22, 16, 2024, 'nan', 300.00, 123, 'Bìa mềm', 46400.00, 'Khi nói đến nhiệm vụ \"giữ gìn sự trong sáng của tiếng Việt\", khá nhiều người trong chúng ta thường nghĩ trước tiên đến việc thay thế những từ \"Hán-Việt\" bằng những từ \"thuần Việt\", mà ít khi nghĩ đến việc tìm cách làm sao cho câu văn được đúng mẹo luật, được trong sáng và chững chạc, không què cụt hay ngô nghê như văn một người ngoại quốc.\n\n\n...Ta có thể nghe thấy ở khắp nơi những lời than phiền, chê trách nặng lời về tình trạng yếu kém trong cách hành văn của những bài báo, những cuốn sách, những bài nói được truyền đi từ các đài phát thanh và truyền thanh, truyền hình. Những câu văn \"bất thành cú\", những lỗi thô bạo về lô-gích, những từ ngữ dùng sai nghĩa hay không đúng chỗ, đều có thể gặp trong bất cứ lĩnh vực hoạt động nào.', NULL, 0, 100, '2026-05-26 13:23:56', '2026-05-26 13:23:56', 1);
INSERT INTO `books` VALUES (109, 'Test Book Persistence 1780781194074', 'Test Author', 12, 1, 2026, '14 x 20 cm', 200.00, 150, 'Bìa mềm', 50000.00, 'Test Description', 1, 0, 100, '2026-06-07 04:26:34', '2026-06-07 16:15:04', 1);
INSERT INTO `books` VALUES (111, 'Sách Tự Động 1781264587678', 'Tác giả test', 12, 1, NULL, '', NULL, NULL, '', 150000.00, '', NULL, 0, 10, '2026-06-12 18:43:08', '2026-06-12 18:43:08', 1);
INSERT INTO `books` VALUES (112, 'Sách Sau Sửa 1781264595023', 'Tác giả test', 12, 1, NULL, '', NULL, NULL, '', 150000.00, '', NULL, 0, 10, '2026-06-12 18:43:14', '2026-06-12 18:43:24', 1);

-- ----------------------------
-- Table structure for cart_items
-- ----------------------------
DROP TABLE IF EXISTS `cart_items`;
CREATE TABLE `cart_items`  (
  `cart_id` int(10) UNSIGNED NOT NULL,
  `b_id` int(10) UNSIGNED NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`cart_id`, `b_id`) USING BTREE,
  INDEX `b_id`(`b_id`) USING BTREE,
  CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`cart_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`b_id`) REFERENCES `books` (`b_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cart_items
-- ----------------------------

-- ----------------------------
-- Table structure for carts
-- ----------------------------
DROP TABLE IF EXISTS `carts`;
CREATE TABLE `carts`  (
  `cart_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `uid` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  `create_at` datetime(6) NULL DEFAULT NULL,
  `update_at` datetime(6) NULL DEFAULT NULL,
  PRIMARY KEY (`cart_id`) USING BTREE,
  UNIQUE INDEX `uid`(`uid`) USING BTREE,
  CONSTRAINT `carts_ibfk_1` FOREIGN KEY (`uid`) REFERENCES `users` (`uid`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of carts
-- ----------------------------
INSERT INTO `carts` VALUES (1, 58, '2026-05-26 13:43:38', '2026-05-26 13:43:38', '2026-05-26 13:43:38.000000', '2026-05-26 13:43:38.000000');

-- ----------------------------
-- Table structure for categories
-- ----------------------------
DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories`  (
  `category_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `category_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `update_at` datetime NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  `create_at` datetime(6) NULL DEFAULT NULL,
  PRIMARY KEY (`category_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 54 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of categories
-- ----------------------------
INSERT INTO `categories` VALUES (12, 'Tiểu thuyết', '2026-06-06 04:51:03', '2026-06-03 04:50:53.000000');
INSERT INTO `categories` VALUES (13, 'Văn học', '2026-06-06 04:51:10', '2026-06-01 04:51:04.000000');
INSERT INTO `categories` VALUES (14, 'Truyện ngắn', '2026-06-06 04:51:15', '2026-06-05 04:51:12.000000');
INSERT INTO `categories` VALUES (15, 'Kinh tế', '2026-06-06 04:51:20', '2026-05-31 04:51:16.000000');
INSERT INTO `categories` VALUES (16, 'Tâm lý', '2026-06-06 04:51:27', '2026-06-02 00:51:21.000000');
INSERT INTO `categories` VALUES (17, 'Thiếu nhi', '2026-06-06 04:51:32', '2026-06-03 08:51:28.000000');
INSERT INTO `categories` VALUES (18, 'Sách giáo khoa', '2026-06-06 04:51:37', '2026-06-04 06:51:33.000000');
INSERT INTO `categories` VALUES (19, 'Truyện Tranh', '2026-06-06 04:51:43', '2026-05-27 06:51:38.000000');
INSERT INTO `categories` VALUES (20, 'Kỹ năng sống', '2026-06-06 04:51:50', '2026-05-14 04:51:44.000000');
INSERT INTO `categories` VALUES (21, 'Giáo trình', '2026-06-06 04:51:54', '2026-05-04 04:51:51.000000');
INSERT INTO `categories` VALUES (22, 'Khác', '2026-06-06 04:52:00', '2026-06-01 01:51:55.000000');
INSERT INTO `categories` VALUES (23, 'Đang cập nhật', '2026-06-06 04:52:07', '2026-06-04 04:52:01.000000');
INSERT INTO `categories` VALUES (34, 'Mới_1780699764302', '2026-06-06 05:49:28', '2026-06-06 05:49:28.000000');
INSERT INTO `categories` VALUES (35, 'Mới_1780699790488', '2026-06-07 01:14:05', '2026-06-06 05:49:54.000000');
INSERT INTO `categories` VALUES (38, 'testaa', '2026-06-07 14:03:22', '2026-06-07 01:14:11.000000');
INSERT INTO `categories` VALUES (39, 'aaa', '2026-06-07 16:31:58', '2026-06-07 16:31:58.000000');
INSERT INTO `categories` VALUES (40, 'Mới_1780825194182', '2026-06-07 16:39:58', '2026-06-07 16:39:58.000000');
INSERT INTO `categories` VALUES (41, 'Mới_1780825325770', '2026-06-07 16:42:10', '2026-06-07 16:42:10.000000');
INSERT INTO `categories` VALUES (42, 'Mới_1780999544834', '2026-06-09 17:06:03', '2026-06-09 17:06:03.000000');
INSERT INTO `categories` VALUES (43, 'Mới_1780999593513', '2026-06-09 17:18:48', '2026-06-09 17:18:48.000000');
INSERT INTO `categories` VALUES (44, 'Mới_1781232069382', '2026-06-12 09:41:15', '2026-06-12 09:41:15.000000');
INSERT INTO `categories` VALUES (45, 'Xoa_1781234645061', '2026-06-12 10:24:07', '2026-06-12 10:24:07.000000');
INSERT INTO `categories` VALUES (46, 'Xoa_1781235000788', '2026-06-12 10:30:02', '2026-06-12 10:30:02.000000');
INSERT INTO `categories` VALUES (47, 'Mới_1781236828573', '2026-06-12 11:00:33', '2026-06-12 11:00:33.000000');
INSERT INTO `categories` VALUES (48, 'Mới_1781237090415', '2026-06-12 11:04:55', '2026-06-12 11:04:55.000000');
INSERT INTO `categories` VALUES (49, 'Danh mục test trùng', '2026-06-12 11:04:56', '2026-06-12 11:04:56.000000');
INSERT INTO `categories` VALUES (50, 'Mới_1781334218278', '2026-06-13 14:04:27', '2026-06-13 14:04:27.000000');
INSERT INTO `categories` VALUES (51, 'Mới_1781399275970', '2026-06-14 08:18:28', '2026-06-14 08:18:28.000000');
INSERT INTO `categories` VALUES (52, 'Mới_1781401037635', '2026-06-14 08:48:09', '2026-06-14 08:48:09.000000');
INSERT INTO `categories` VALUES (53, 'Mới_1781402563145', '2026-06-14 09:12:26', '2026-06-14 09:12:26.000000');

-- ----------------------------
-- Table structure for images
-- ----------------------------
DROP TABLE IF EXISTS `images`;
CREATE TABLE `images`  (
  `img_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `b_id` int(10) UNSIGNED NOT NULL,
  `source_img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `is_thumbnail` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`img_id`) USING BTREE,
  INDEX `b_id`(`b_id`) USING BTREE,
  CONSTRAINT `images_ibfk_1` FOREIGN KEY (`b_id`) REFERENCES `books` (`b_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 324 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of images
-- ----------------------------
INSERT INTO `images` VALUES (1, 1, '/img/product_imgs/nha-gia-kim/nha-gia-kim-tb-2026_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (2, 1, '/img/product_imgs/nha-gia-kim/nha-gia-kim-tb-2026_1.jpg', 0);
INSERT INTO `images` VALUES (3, 1, '/img/product_imgs/nha-gia-kim/nha-gia-kim-tb-2026_2.jpg', 0);
INSERT INTO `images` VALUES (4, 2, '/img/product_imgs/xu-tuyet/xu-tuyet_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (5, 2, '/img/product_imgs/xu-tuyet/xu-tuyet_1.jpg', 0);
INSERT INTO `images` VALUES (6, 2, '/img/product_imgs/xu-tuyet/xu-tuyet_2.jpg', 0);
INSERT INTO `images` VALUES (7, 2, '/img/product_imgs/xu-tuyet/xu-tuyet_3.jpg', 0);
INSERT INTO `images` VALUES (8, 3, '/img/product_imgs/suc-manh-cua-su-tu-te-tb-2022/suc-manh-cua-su-tu-te-tb-2022_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (9, 3, '/img/product_imgs/suc-manh-cua-su-tu-te-tb-2022/suc-manh-cua-su-tu-te-tb-2022_1.jpg', 0);
INSERT INTO `images` VALUES (10, 4, '/img/product_imgs/nhung-chiec-cau-o-quan-madison-tb-2022/nhung-chiec-cau-o-quan-madison-tb-2022_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (11, 4, '/img/product_imgs/nhung-chiec-cau-o-quan-madison-tb-2022/nhung-chiec-cau-o-quan-madison-tb-2022_1.jpg', 0);
INSERT INTO `images` VALUES (12, 5, '/img/product_imgs/thay-doi-ti-hon-hieu-qua-bat-ngo-tb-2024/thay-doi-ti-hon-hieu-qua-bat-ngo-tb-2024_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (13, 5, '/img/product_imgs/thay-doi-ti-hon-hieu-qua-bat-ngo-tb-2024/thay-doi-ti-hon-hieu-qua-bat-ngo-tb-2024_1.jpg', 0);
INSERT INTO `images` VALUES (14, 5, '/img/product_imgs/thay-doi-ti-hon-hieu-qua-bat-ngo-tb-2024/thay-doi-ti-hon-hieu-qua-bat-ngo-tb-2024_2.jpg', 0);
INSERT INTO `images` VALUES (15, 5, '/img/product_imgs/thay-doi-ti-hon-hieu-qua-bat-ngo-tb-2024/thay-doi-ti-hon-hieu-qua-bat-ngo-tb-2024_3.jpg', 0);
INSERT INTO `images` VALUES (16, 6, '/img/product_imgs/ac-nu-nua-voi-truyen-ki-hoan-hon-oi-xac-tap-3-light-novel/ac-nu-nua-voi-truyen-ki-hoan-hon-oi-xac-tap-3-light-novel_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (17, 6, '/img/product_imgs/ac-nu-nua-voi-truyen-ki-hoan-hon-oi-xac-tap-3-light-novel/ac-nu-nua-voi-truyen-ki-hoan-hon-oi-xac-tap-3-light-novel_1.jpg', 0);
INSERT INTO `images` VALUES (18, 6, '/img/product_imgs/ac-nu-nua-voi-truyen-ki-hoan-hon-oi-xac-tap-3-light-novel/ac-nu-nua-voi-truyen-ki-hoan-hon-oi-xac-tap-3-light-novel_2.jpg', 0);
INSERT INTO `images` VALUES (19, 7, '/img/product_imgs/lam-ban-voi-co-nang-de-thuong-nhi-lop-tap-4-ban-gioi-han/lam-ban-voi-co-nang-de-thuong-nhi-lop-tap-4-ban-gioi-han_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (20, 7, '/img/product_imgs/lam-ban-voi-co-nang-de-thuong-nhi-lop-tap-4-ban-gioi-han/lam-ban-voi-co-nang-de-thuong-nhi-lop-tap-4-ban-gioi-han_1.jpg', 0);
INSERT INTO `images` VALUES (21, 7, '/img/product_imgs/lam-ban-voi-co-nang-de-thuong-nhi-lop-tap-4-ban-gioi-han/lam-ban-voi-co-nang-de-thuong-nhi-lop-tap-4-ban-gioi-han_2.jpg', 0);
INSERT INTO `images` VALUES (22, 8, '/img/product_imgs/lam-ban-voi-co-nang-de-thuong-nhi-lop-tap-4/lam-ban-voi-co-nang-de-thuong-nhi-lop-tap-4_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (23, 8, '/img/product_imgs/lam-ban-voi-co-nang-de-thuong-nhi-lop-tap-4/lam-ban-voi-co-nang-de-thuong-nhi-lop-tap-4_1.jpg', 0);
INSERT INTO `images` VALUES (24, 8, '/img/product_imgs/lam-ban-voi-co-nang-de-thuong-nhi-lop-tap-4/lam-ban-voi-co-nang-de-thuong-nhi-lop-tap-4_2.jpg', 0);
INSERT INTO `images` VALUES (25, 9, '/img/product_imgs/nguoi-tuyet-cua-em-co-the-song-uoc-bao-lau-tap-1/nguoi-tuyet-cua-em-co-the-song-uoc-bao-lau-tap-1_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (26, 9, '/img/product_imgs/nguoi-tuyet-cua-em-co-the-song-uoc-bao-lau-tap-1/nguoi-tuyet-cua-em-co-the-song-uoc-bao-lau-tap-1_1.jpg', 0);
INSERT INTO `images` VALUES (27, 9, '/img/product_imgs/nguoi-tuyet-cua-em-co-the-song-uoc-bao-lau-tap-1/nguoi-tuyet-cua-em-co-the-song-uoc-bao-lau-tap-1_2.jpg', 0);
INSERT INTO `images` VALUES (28, 10, '/img/product_imgs/minh-hon/minh-hon_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (29, 10, '/img/product_imgs/minh-hon/minh-hon_1.jpg', 0);
INSERT INTO `images` VALUES (30, 10, '/img/product_imgs/minh-hon/minh-hon_2.jpg', 0);
INSERT INTO `images` VALUES (31, 11, '/img/product_imgs/ky-uc-cua-tinh-vinh-su/ky-uc-cua-tinh-vinh-su_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (32, 11, '/img/product_imgs/ky-uc-cua-tinh-vinh-su/ky-uc-cua-tinh-vinh-su_1.jpg', 0);
INSERT INTO `images` VALUES (33, 11, '/img/product_imgs/ky-uc-cua-tinh-vinh-su/ky-uc-cua-tinh-vinh-su_2.jpg', 0);
INSERT INTO `images` VALUES (34, 11, '/img/product_imgs/ky-uc-cua-tinh-vinh-su/ky-uc-cua-tinh-vinh-su_3.jpg', 0);
INSERT INTO `images` VALUES (35, 12, '/img/product_imgs/cam-noi-chuyen-phong-nguyet-tap-1/cam-noi-chuyen-phong-nguyet-tap-1_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (36, 12, '/img/product_imgs/cam-noi-chuyen-phong-nguyet-tap-1/cam-noi-chuyen-phong-nguyet-tap-1_1.jpg', 0);
INSERT INTO `images` VALUES (37, 12, '/img/product_imgs/cam-noi-chuyen-phong-nguyet-tap-1/cam-noi-chuyen-phong-nguyet-tap-1_2.jpg', 0);
INSERT INTO `images` VALUES (38, 12, '/img/product_imgs/cam-noi-chuyen-phong-nguyet-tap-1/cam-noi-chuyen-phong-nguyet-tap-1_3.jpg', 0);
INSERT INTO `images` VALUES (39, 12, '/img/product_imgs/cam-noi-chuyen-phong-nguyet-tap-1/cam-noi-chuyen-phong-nguyet-tap-1_4.jpg', 0);
INSERT INTO `images` VALUES (40, 13, '/img/product_imgs/en-khong-hat-bong-tai-ban-nam-2026/en-khong-hat-bong-tai-ban-nam-2026_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (41, 13, '/img/product_imgs/en-khong-hat-bong-tai-ban-nam-2026/en-khong-hat-bong-tai-ban-nam-2026_1.jpg', 0);
INSERT INTO `images` VALUES (42, 13, '/img/product_imgs/en-khong-hat-bong-tai-ban-nam-2026/en-khong-hat-bong-tai-ban-nam-2026_2.jpg', 0);
INSERT INTO `images` VALUES (43, 13, '/img/product_imgs/en-khong-hat-bong-tai-ban-nam-2026/en-khong-hat-bong-tai-ban-nam-2026_3.jpg', 0);
INSERT INTO `images` VALUES (44, 14, '/img/product_imgs/pha-ao-di-gioi-cung-nu-than-khong-tin-o-tap-6/pha-ao-di-gioi-cung-nu-than-khong-tin-o-tap-6_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (45, 14, '/img/product_imgs/pha-ao-di-gioi-cung-nu-than-khong-tin-o-tap-6/pha-ao-di-gioi-cung-nu-than-khong-tin-o-tap-6_1.jpg', 0);
INSERT INTO `images` VALUES (46, 14, '/img/product_imgs/pha-ao-di-gioi-cung-nu-than-khong-tin-o-tap-6/pha-ao-di-gioi-cung-nu-than-khong-tin-o-tap-6_2.jpg', 0);
INSERT INTO `images` VALUES (47, 14, '/img/product_imgs/pha-ao-di-gioi-cung-nu-than-khong-tin-o-tap-6/pha-ao-di-gioi-cung-nu-than-khong-tin-o-tap-6_3.jpg', 0);
INSERT INTO `images` VALUES (48, 14, '/img/product_imgs/pha-ao-di-gioi-cung-nu-than-khong-tin-o-tap-6/pha-ao-di-gioi-cung-nu-than-khong-tin-o-tap-6_4.jpg', 0);
INSERT INTO `images` VALUES (49, 15, '/img/product_imgs/hen-ho-voi-nguoi-sieu-de-thuong-nhu-to-i-tap-2/hen-ho-voi-nguoi-sieu-de-thuong-nhu-to-i-tap-2_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (50, 15, '/img/product_imgs/hen-ho-voi-nguoi-sieu-de-thuong-nhu-to-i-tap-2/hen-ho-voi-nguoi-sieu-de-thuong-nhu-to-i-tap-2_1.jpg', 0);
INSERT INTO `images` VALUES (51, 15, '/img/product_imgs/hen-ho-voi-nguoi-sieu-de-thuong-nhu-to-i-tap-2/hen-ho-voi-nguoi-sieu-de-thuong-nhu-to-i-tap-2_2.jpg', 0);
INSERT INTO `images` VALUES (52, 15, '/img/product_imgs/hen-ho-voi-nguoi-sieu-de-thuong-nhu-to-i-tap-2/hen-ho-voi-nguoi-sieu-de-thuong-nhu-to-i-tap-2_3.jpg', 0);
INSERT INTO `images` VALUES (53, 16, '/img/product_imgs/lac-giua-tan-so-chua-lanh/lac-giua-tan-so-chua-lanh_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (54, 16, '/img/product_imgs/lac-giua-tan-so-chua-lanh/lac-giua-tan-so-chua-lanh_1.jpg', 0);
INSERT INTO `images` VALUES (55, 17, '/img/product_imgs/ksd-978604392608trong-phong-cho-voi-bac-si-wynn/ksd-978604392608trong-phong-cho-voi-bac-si-wynn_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (56, 17, '/img/product_imgs/ksd-978604392608trong-phong-cho-voi-bac-si-wynn/ksd-978604392608trong-phong-cho-voi-bac-si-wynn_1.jpg', 0);
INSERT INTO `images` VALUES (57, 18, '/img/product_imgs/12-cach-yeu/12-cach-yeu_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (58, 18, '/img/product_imgs/12-cach-yeu/12-cach-yeu_1.jpg', 0);
INSERT INTO `images` VALUES (59, 19, '/img/product_imgs/1987-30-chua-phai-la-tet/1987-30-chua-phai-la-tet_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (60, 19, '/img/product_imgs/1987-30-chua-phai-la-tet/1987-30-chua-phai-la-tet_1.jpg', 0);
INSERT INTO `images` VALUES (61, 20, '/img/product_imgs/3-nguoi-tre-o-quan-ruou-mang-ten-nghiep-chuong/3-nguoi-tre-o-quan-ruou-mang-ten-nghiep-chuong_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (62, 20, '/img/product_imgs/3-nguoi-tre-o-quan-ruou-mang-ten-nghiep-chuong/3-nguoi-tre-o-quan-ruou-mang-ten-nghiep-chuong_1.jpg', 0);
INSERT INTO `images` VALUES (63, 21, '/img/product_imgs/5678-buoc-chan-quanh-ho-guom/5678-buoc-chan-quanh-ho-guom_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (64, 21, '/img/product_imgs/5678-buoc-chan-quanh-ho-guom/5678-buoc-chan-quanh-ho-guom_1.jpg', 0);
INSERT INTO `images` VALUES (65, 22, '/img/product_imgs/9-nho-10-thuong-24-gio-nham-nhi/9-nho-10-thuong-24-gio-nham-nhi_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (66, 22, '/img/product_imgs/9-nho-10-thuong-24-gio-nham-nhi/9-nho-10-thuong-24-gio-nham-nhi_1.jpg', 0);
INSERT INTO `images` VALUES (67, 23, '/img/product_imgs/het-hangneu-biet-tram-nam-la-huu-han-tai-ban-nam-2021/het-hangneu-biet-tram-nam-la-huu-han-tai-ban-nam-2021_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (68, 23, '/img/product_imgs/het-hangneu-biet-tram-nam-la-huu-han-tai-ban-nam-2021/het-hangneu-biet-tram-nam-la-huu-han-tai-ban-nam-2021_1.jpg', 0);
INSERT INTO `images` VALUES (69, 24, '/img/product_imgs/adn-tinh-yeu/adn-tinh-yeu_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (70, 24, '/img/product_imgs/adn-tinh-yeu/adn-tinh-yeu_1.jpg', 0);
INSERT INTO `images` VALUES (71, 25, '/img/product_imgs/1-thang-9-bai/1-thang-9-bai_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (72, 25, '/img/product_imgs/1-thang-9-bai/1-thang-9-bai_1.jpg', 0);
INSERT INTO `images` VALUES (73, 26, '/img/product_imgs/10-buoc-cat-canh-thuong-hieu/10-buoc-cat-canh-thuong-hieu_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (74, 26, '/img/product_imgs/10-buoc-cat-canh-thuong-hieu/10-buoc-cat-canh-thuong-hieu_1.jpg', 0);
INSERT INTO `images` VALUES (75, 27, '/img/product_imgs/10-buoc-thuc-hanh-tro-thanh-chuyen-gia-thuyet-trinh/10-buoc-thuc-hanh-tro-thanh-chuyen-gia-thuyet-trinh_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (76, 27, '/img/product_imgs/10-buoc-thuc-hanh-tro-thanh-chuyen-gia-thuyet-trinh/10-buoc-thuc-hanh-tro-thanh-chuyen-gia-thuyet-trinh_1.jpg', 0);
INSERT INTO `images` VALUES (77, 28, '/img/product_imgs/10-chien-luoc-inh-vi-thuong-hieu-ca-nhan-trong-thoi-ai-so/10-chien-luoc-inh-vi-thuong-hieu-ca-nhan-trong-thoi-ai-so_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (78, 28, '/img/product_imgs/10-chien-luoc-inh-vi-thuong-hieu-ca-nhan-trong-thoi-ai-so/10-chien-luoc-inh-vi-thuong-hieu-ca-nhan-trong-thoi-ai-so_1.jpg', 0);
INSERT INTO `images` VALUES (79, 29, '/img/product_imgs/100-quy-luat-bat-bien-e-thanh-cong-trong-kinh-doanh-tai-ban-nam-2022/100-quy-luat-bat-bien-e-thanh-cong-trong-kinh-doanh-tai-ban-nam-2022_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (80, 29, '/img/product_imgs/100-quy-luat-bat-bien-e-thanh-cong-trong-kinh-doanh-tai-ban-nam-2022/100-quy-luat-bat-bien-e-thanh-cong-trong-kinh-doanh-tai-ban-nam-2022_1.jpg', 0);
INSERT INTO `images` VALUES (81, 30, '/img/product_imgs/101-loi-khuyen-tai-chinh-ca-nhan-tu-thai-pham/101-loi-khuyen-tai-chinh-ca-nhan-tu-thai-pham_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (82, 30, '/img/product_imgs/101-loi-khuyen-tai-chinh-ca-nhan-tu-thai-pham/101-loi-khuyen-tai-chinh-ca-nhan-tu-thai-pham_1.jpg', 0);
INSERT INTO `images` VALUES (83, 31, '/img/product_imgs/101-tinh-huong-nhan-su-nan-giai-tai-ban-nam-2023/101-tinh-huong-nhan-su-nan-giai-tai-ban-nam-2023_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (84, 31, '/img/product_imgs/101-tinh-huong-nhan-su-nan-giai-tai-ban-nam-2023/101-tinh-huong-nhan-su-nan-giai-tai-ban-nam-2023_1.jpg', 0);
INSERT INTO `images` VALUES (85, 32, '/img/product_imgs/11-loi-khuyen-danh-cho-the-he-tre-cua-bill-gates-tai-ban-nam-2023/11-loi-khuyen-danh-cho-the-he-tre-cua-bill-gates-tai-ban-nam-2023_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (86, 32, '/img/product_imgs/11-loi-khuyen-danh-cho-the-he-tre-cua-bill-gates-tai-ban-nam-2023/11-loi-khuyen-danh-cho-the-he-tre-cua-bill-gates-tai-ban-nam-2023_1.jpg', 0);
INSERT INTO `images` VALUES (87, 33, '/img/product_imgs/12-nguyen-tac-quan-tri-kinh-doanh-cua-inamori/12-nguyen-tac-quan-tri-kinh-doanh-cua-inamori_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (88, 33, '/img/product_imgs/12-nguyen-tac-quan-tri-kinh-doanh-cua-inamori/12-nguyen-tac-quan-tri-kinh-doanh-cua-inamori_1.jpg', 0);
INSERT INTO `images` VALUES (89, 34, '/img/product_imgs/ksd-hetnghe-thuat-tu-duy-chien-luoc/ksd-hetnghe-thuat-tu-duy-chien-luoc_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (90, 34, '/img/product_imgs/ksd-hetnghe-thuat-tu-duy-chien-luoc/ksd-hetnghe-thuat-tu-duy-chien-luoc_1.jpg', 0);
INSERT INTO `images` VALUES (91, 35, '/img/product_imgs/su-that-tam-ly-ve-ocd/su-that-tam-ly-ve-ocd_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (92, 35, '/img/product_imgs/su-that-tam-ly-ve-ocd/su-that-tam-ly-ve-ocd_1.jpg', 0);
INSERT INTO `images` VALUES (93, 35, '/img/product_imgs/su-that-tam-ly-ve-ocd/su-that-tam-ly-ve-ocd_2.jpg', 0);
INSERT INTO `images` VALUES (94, 36, '/img/product_imgs/muon-ieu-am-thanh-muon-cach-chua-lanh/muon-ieu-am-thanh-muon-cach-chua-lanh_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (95, 36, '/img/product_imgs/muon-ieu-am-thanh-muon-cach-chua-lanh/muon-ieu-am-thanh-muon-cach-chua-lanh_1.jpg', 0);
INSERT INTO `images` VALUES (96, 36, '/img/product_imgs/muon-ieu-am-thanh-muon-cach-chua-lanh/muon-ieu-am-thanh-muon-cach-chua-lanh_2.jpg', 0);
INSERT INTO `images` VALUES (97, 36, '/img/product_imgs/muon-ieu-am-thanh-muon-cach-chua-lanh/muon-ieu-am-thanh-muon-cach-chua-lanh_3.jpg', 0);
INSERT INTO `images` VALUES (98, 37, '/img/product_imgs/kham-pha-bo-nao-ke-thai-nhan-cach/kham-pha-bo-nao-ke-thai-nhan-cach_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (99, 37, '/img/product_imgs/kham-pha-bo-nao-ke-thai-nhan-cach/kham-pha-bo-nao-ke-thai-nhan-cach_1.jpg', 0);
INSERT INTO `images` VALUES (100, 37, '/img/product_imgs/kham-pha-bo-nao-ke-thai-nhan-cach/kham-pha-bo-nao-ke-thai-nhan-cach_2.jpg', 0);
INSERT INTO `images` VALUES (101, 38, '/img/product_imgs/giai-ma-tam-tri-ac-nhan/giai-ma-tam-tri-ac-nhan_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (102, 38, '/img/product_imgs/giai-ma-tam-tri-ac-nhan/giai-ma-tam-tri-ac-nhan_1.jpg', 0);
INSERT INTO `images` VALUES (103, 38, '/img/product_imgs/giai-ma-tam-tri-ac-nhan/giai-ma-tam-tri-ac-nhan_2.jpg', 0);
INSERT INTO `images` VALUES (104, 38, '/img/product_imgs/giai-ma-tam-tri-ac-nhan/giai-ma-tam-tri-ac-nhan_3.jpg', 0);
INSERT INTO `images` VALUES (105, 38, '/img/product_imgs/giai-ma-tam-tri-ac-nhan/giai-ma-tam-tri-ac-nhan_4.jpg', 0);
INSERT INTO `images` VALUES (106, 38, '/img/product_imgs/giai-ma-tam-tri-ac-nhan/giai-ma-tam-tri-ac-nhan_5.jpg', 0);
INSERT INTO `images` VALUES (107, 38, '/img/product_imgs/giai-ma-tam-tri-ac-nhan/giai-ma-tam-tri-ac-nhan_6.jpg', 0);
INSERT INTO `images` VALUES (108, 38, '/img/product_imgs/giai-ma-tam-tri-ac-nhan/giai-ma-tam-tri-ac-nhan_7.jpg', 0);
INSERT INTO `images` VALUES (109, 38, '/img/product_imgs/giai-ma-tam-tri-ac-nhan/giai-ma-tam-tri-ac-nhan_8.jpg', 0);
INSERT INTO `images` VALUES (110, 38, '/img/product_imgs/giai-ma-tam-tri-ac-nhan/giai-ma-tam-tri-ac-nhan_9.jpg', 0);
INSERT INTO `images` VALUES (111, 39, '/img/product_imgs/ke-ai-ky/ke-ai-ky_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (112, 39, '/img/product_imgs/ke-ai-ky/ke-ai-ky_1.jpg', 0);
INSERT INTO `images` VALUES (113, 39, '/img/product_imgs/ke-ai-ky/ke-ai-ky_2.jpg', 0);
INSERT INTO `images` VALUES (114, 40, '/img/product_imgs/tron-ven-tung-giac-quan/tron-ven-tung-giac-quan_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (115, 40, '/img/product_imgs/tron-ven-tung-giac-quan/tron-ven-tung-giac-quan_1.jpg', 0);
INSERT INTO `images` VALUES (116, 40, '/img/product_imgs/tron-ven-tung-giac-quan/tron-ven-tung-giac-quan_2.jpg', 0);
INSERT INTO `images` VALUES (117, 40, '/img/product_imgs/tron-ven-tung-giac-quan/tron-ven-tung-giac-quan_3.jpg', 0);
INSERT INTO `images` VALUES (118, 40, '/img/product_imgs/tron-ven-tung-giac-quan/tron-ven-tung-giac-quan_4.jpg', 0);
INSERT INTO `images` VALUES (119, 40, '/img/product_imgs/tron-ven-tung-giac-quan/tron-ven-tung-giac-quan_5.jpg', 0);
INSERT INTO `images` VALUES (120, 40, '/img/product_imgs/tron-ven-tung-giac-quan/tron-ven-tung-giac-quan_6.jpg', 0);
INSERT INTO `images` VALUES (121, 40, '/img/product_imgs/tron-ven-tung-giac-quan/tron-ven-tung-giac-quan_7.jpg', 0);
INSERT INTO `images` VALUES (122, 40, '/img/product_imgs/tron-ven-tung-giac-quan/tron-ven-tung-giac-quan_8.jpg', 0);
INSERT INTO `images` VALUES (123, 41, '/img/product_imgs/coi-nguon-cua-hanh-phuc/coi-nguon-cua-hanh-phuc_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (124, 41, '/img/product_imgs/coi-nguon-cua-hanh-phuc/coi-nguon-cua-hanh-phuc_1.jpg', 0);
INSERT INTO `images` VALUES (125, 41, '/img/product_imgs/coi-nguon-cua-hanh-phuc/coi-nguon-cua-hanh-phuc_2.jpg', 0);
INSERT INTO `images` VALUES (126, 41, '/img/product_imgs/coi-nguon-cua-hanh-phuc/coi-nguon-cua-hanh-phuc_3.jpg', 0);
INSERT INTO `images` VALUES (127, 41, '/img/product_imgs/coi-nguon-cua-hanh-phuc/coi-nguon-cua-hanh-phuc_4.jpg', 0);
INSERT INTO `images` VALUES (128, 41, '/img/product_imgs/coi-nguon-cua-hanh-phuc/coi-nguon-cua-hanh-phuc_5.jpg', 0);
INSERT INTO `images` VALUES (129, 41, '/img/product_imgs/coi-nguon-cua-hanh-phuc/coi-nguon-cua-hanh-phuc_6.jpg', 0);
INSERT INTO `images` VALUES (130, 41, '/img/product_imgs/coi-nguon-cua-hanh-phuc/coi-nguon-cua-hanh-phuc_7.jpg', 0);
INSERT INTO `images` VALUES (131, 42, '/img/product_imgs/coi-troi-linh-hon-hanh-trinh-vuot-qua-gioi-han-cua-chinh-minh/coi-troi-linh-hon-hanh-trinh-vuot-qua-gioi-han-cua-chinh-minh_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (132, 42, '/img/product_imgs/coi-troi-linh-hon-hanh-trinh-vuot-qua-gioi-han-cua-chinh-minh/coi-troi-linh-hon-hanh-trinh-vuot-qua-gioi-han-cua-chinh-minh_1.jpg', 0);
INSERT INTO `images` VALUES (133, 42, '/img/product_imgs/coi-troi-linh-hon-hanh-trinh-vuot-qua-gioi-han-cua-chinh-minh/coi-troi-linh-hon-hanh-trinh-vuot-qua-gioi-han-cua-chinh-minh_2.jpg', 0);
INSERT INTO `images` VALUES (134, 42, '/img/product_imgs/coi-troi-linh-hon-hanh-trinh-vuot-qua-gioi-han-cua-chinh-minh/coi-troi-linh-hon-hanh-trinh-vuot-qua-gioi-han-cua-chinh-minh_3.jpg', 0);
INSERT INTO `images` VALUES (135, 42, '/img/product_imgs/coi-troi-linh-hon-hanh-trinh-vuot-qua-gioi-han-cua-chinh-minh/coi-troi-linh-hon-hanh-trinh-vuot-qua-gioi-han-cua-chinh-minh_4.jpg', 0);
INSERT INTO `images` VALUES (136, 42, '/img/product_imgs/coi-troi-linh-hon-hanh-trinh-vuot-qua-gioi-han-cua-chinh-minh/coi-troi-linh-hon-hanh-trinh-vuot-qua-gioi-han-cua-chinh-minh_5.jpg', 0);
INSERT INTO `images` VALUES (137, 42, '/img/product_imgs/coi-troi-linh-hon-hanh-trinh-vuot-qua-gioi-han-cua-chinh-minh/coi-troi-linh-hon-hanh-trinh-vuot-qua-gioi-han-cua-chinh-minh_6.jpg', 0);
INSERT INTO `images` VALUES (138, 43, '/img/product_imgs/dien-bien-tam-ly-hanh-vi/dien-bien-tam-ly-hanh-vi_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (139, 43, '/img/product_imgs/dien-bien-tam-ly-hanh-vi/dien-bien-tam-ly-hanh-vi_1.jpg', 0);
INSERT INTO `images` VALUES (140, 43, '/img/product_imgs/dien-bien-tam-ly-hanh-vi/dien-bien-tam-ly-hanh-vi_2.jpg', 0);
INSERT INTO `images` VALUES (141, 43, '/img/product_imgs/dien-bien-tam-ly-hanh-vi/dien-bien-tam-ly-hanh-vi_3.jpg', 0);
INSERT INTO `images` VALUES (142, 43, '/img/product_imgs/dien-bien-tam-ly-hanh-vi/dien-bien-tam-ly-hanh-vi_4.jpg', 0);
INSERT INTO `images` VALUES (143, 43, '/img/product_imgs/dien-bien-tam-ly-hanh-vi/dien-bien-tam-ly-hanh-vi_5.jpg', 0);
INSERT INTO `images` VALUES (144, 44, '/img/product_imgs/khi-nguoi-eq-cao-yeu-bi-kip-tha-thinh-sieu-dinh/khi-nguoi-eq-cao-yeu-bi-kip-tha-thinh-sieu-dinh_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (145, 44, '/img/product_imgs/khi-nguoi-eq-cao-yeu-bi-kip-tha-thinh-sieu-dinh/khi-nguoi-eq-cao-yeu-bi-kip-tha-thinh-sieu-dinh_1.jpg', 0);
INSERT INTO `images` VALUES (146, 44, '/img/product_imgs/khi-nguoi-eq-cao-yeu-bi-kip-tha-thinh-sieu-dinh/khi-nguoi-eq-cao-yeu-bi-kip-tha-thinh-sieu-dinh_2.jpg', 0);
INSERT INTO `images` VALUES (147, 44, '/img/product_imgs/khi-nguoi-eq-cao-yeu-bi-kip-tha-thinh-sieu-dinh/khi-nguoi-eq-cao-yeu-bi-kip-tha-thinh-sieu-dinh_3.jpg', 0);
INSERT INTO `images` VALUES (148, 45, '/img/product_imgs/sticker-boc-dan-lap-lanh-thoi-trang-anime/sticker-boc-dan-lap-lanh-thoi-trang-anime_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (149, 45, '/img/product_imgs/sticker-boc-dan-lap-lanh-thoi-trang-anime/sticker-boc-dan-lap-lanh-thoi-trang-anime_1.jpg', 0);
INSERT INTO `images` VALUES (150, 45, '/img/product_imgs/sticker-boc-dan-lap-lanh-thoi-trang-anime/sticker-boc-dan-lap-lanh-thoi-trang-anime_2.jpg', 0);
INSERT INTO `images` VALUES (151, 46, '/img/product_imgs/tap-ve-theo-net-song-ngu-anh-viet/tap-ve-theo-net-song-ngu-anh-viet_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (152, 46, '/img/product_imgs/tap-ve-theo-net-song-ngu-anh-viet/tap-ve-theo-net-song-ngu-anh-viet_1.jpg', 0);
INSERT INTO `images` VALUES (153, 46, '/img/product_imgs/tap-ve-theo-net-song-ngu-anh-viet/tap-ve-theo-net-song-ngu-anh-viet_2.jpg', 0);
INSERT INTO `images` VALUES (154, 47, '/img/product_imgs/gieo-mam-pham-chat-500-cau-chuyen-bai-hoc-lon-nho/gieo-mam-pham-chat-500-cau-chuyen-bai-hoc-lon-nho_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (155, 47, '/img/product_imgs/gieo-mam-pham-chat-500-cau-chuyen-bai-hoc-lon-nho/gieo-mam-pham-chat-500-cau-chuyen-bai-hoc-lon-nho_1.jpg', 0);
INSERT INTO `images` VALUES (156, 47, '/img/product_imgs/gieo-mam-pham-chat-500-cau-chuyen-bai-hoc-lon-nho/gieo-mam-pham-chat-500-cau-chuyen-bai-hoc-lon-nho_2.jpg', 0);
INSERT INTO `images` VALUES (157, 48, '/img/product_imgs/lo-thuoc-than-cho-co-the-khoe-manh-anh-bai-yeu-quai-cong-veo/lo-thuoc-than-cho-co-the-khoe-manh-anh-bai-yeu-quai-cong-veo_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (158, 48, '/img/product_imgs/lo-thuoc-than-cho-co-the-khoe-manh-anh-bai-yeu-quai-cong-veo/lo-thuoc-than-cho-co-the-khoe-manh-anh-bai-yeu-quai-cong-veo_1.jpg', 0);
INSERT INTO `images` VALUES (159, 48, '/img/product_imgs/lo-thuoc-than-cho-co-the-khoe-manh-anh-bai-yeu-quai-cong-veo/lo-thuoc-than-cho-co-the-khoe-manh-anh-bai-yeu-quai-cong-veo_2.jpg', 0);
INSERT INTO `images` VALUES (160, 49, '/img/product_imgs/lo-thuoc-than-cho-co-the-khoe-manh-hoa-giai-loi-nguyen-beo-phi/lo-thuoc-than-cho-co-the-khoe-manh-hoa-giai-loi-nguyen-beo-phi_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (161, 49, '/img/product_imgs/lo-thuoc-than-cho-co-the-khoe-manh-hoa-giai-loi-nguyen-beo-phi/lo-thuoc-than-cho-co-the-khoe-manh-hoa-giai-loi-nguyen-beo-phi_1.jpg', 0);
INSERT INTO `images` VALUES (162, 49, '/img/product_imgs/lo-thuoc-than-cho-co-the-khoe-manh-hoa-giai-loi-nguyen-beo-phi/lo-thuoc-than-cho-co-the-khoe-manh-hoa-giai-loi-nguyen-beo-phi_2.jpg', 0);
INSERT INTO `images` VALUES (163, 50, '/img/product_imgs/to-mau-baby-three-ngot-ngao-tang-kem-sticker-ang-yeu/to-mau-baby-three-ngot-ngao-tang-kem-sticker-ang-yeu_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (164, 50, '/img/product_imgs/to-mau-baby-three-ngot-ngao-tang-kem-sticker-ang-yeu/to-mau-baby-three-ngot-ngao-tang-kem-sticker-ang-yeu_1.jpg', 0);
INSERT INTO `images` VALUES (165, 50, '/img/product_imgs/to-mau-baby-three-ngot-ngao-tang-kem-sticker-ang-yeu/to-mau-baby-three-ngot-ngao-tang-kem-sticker-ang-yeu_2.jpg', 0);
INSERT INTO `images` VALUES (166, 50, '/img/product_imgs/to-mau-baby-three-ngot-ngao-tang-kem-sticker-ang-yeu/to-mau-baby-three-ngot-ngao-tang-kem-sticker-ang-yeu_3.jpg', 0);
INSERT INTO `images` VALUES (167, 51, '/img/product_imgs/to-mau-baby-three-de-thuong-tang-kem-sticker-ang-yeu/to-mau-baby-three-de-thuong-tang-kem-sticker-ang-yeu_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (168, 51, '/img/product_imgs/to-mau-baby-three-de-thuong-tang-kem-sticker-ang-yeu/to-mau-baby-three-de-thuong-tang-kem-sticker-ang-yeu_1.jpg', 0);
INSERT INTO `images` VALUES (169, 51, '/img/product_imgs/to-mau-baby-three-de-thuong-tang-kem-sticker-ang-yeu/to-mau-baby-three-de-thuong-tang-kem-sticker-ang-yeu_2.jpg', 0);
INSERT INTO `images` VALUES (170, 51, '/img/product_imgs/to-mau-baby-three-de-thuong-tang-kem-sticker-ang-yeu/to-mau-baby-three-de-thuong-tang-kem-sticker-ang-yeu_3.jpg', 0);
INSERT INTO `images` VALUES (171, 52, '/img/product_imgs/capypara-va-nhung-nguoi-ban/capypara-va-nhung-nguoi-ban_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (172, 52, '/img/product_imgs/capypara-va-nhung-nguoi-ban/capypara-va-nhung-nguoi-ban_1.jpg', 0);
INSERT INTO `images` VALUES (173, 52, '/img/product_imgs/capypara-va-nhung-nguoi-ban/capypara-va-nhung-nguoi-ban_2.jpg', 0);
INSERT INTO `images` VALUES (174, 52, '/img/product_imgs/capypara-va-nhung-nguoi-ban/capypara-va-nhung-nguoi-ban_3.jpg', 0);
INSERT INTO `images` VALUES (175, 53, '/img/product_imgs/tu-duy-khac-biet-roi-loan-tang-ong-giam-chu-y-adhd/tu-duy-khac-biet-roi-loan-tang-ong-giam-chu-y-adhd_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (176, 53, '/img/product_imgs/tu-duy-khac-biet-roi-loan-tang-ong-giam-chu-y-adhd/tu-duy-khac-biet-roi-loan-tang-ong-giam-chu-y-adhd_1.jpg', 0);
INSERT INTO `images` VALUES (177, 53, '/img/product_imgs/tu-duy-khac-biet-roi-loan-tang-ong-giam-chu-y-adhd/tu-duy-khac-biet-roi-loan-tang-ong-giam-chu-y-adhd_2.jpg', 0);
INSERT INTO `images` VALUES (178, 53, '/img/product_imgs/tu-duy-khac-biet-roi-loan-tang-ong-giam-chu-y-adhd/tu-duy-khac-biet-roi-loan-tang-ong-giam-chu-y-adhd_3.jpg', 0);
INSERT INTO `images` VALUES (179, 53, '/img/product_imgs/tu-duy-khac-biet-roi-loan-tang-ong-giam-chu-y-adhd/tu-duy-khac-biet-roi-loan-tang-ong-giam-chu-y-adhd_4.jpg', 0);
INSERT INTO `images` VALUES (180, 54, '/img/product_imgs/tu-thuc-gap-tien-truyen-co-tich-viet-nam-ac-sac-sn/tu-thuc-gap-tien-truyen-co-tich-viet-nam-ac-sac-sn_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (181, 54, '/img/product_imgs/tu-thuc-gap-tien-truyen-co-tich-viet-nam-ac-sac-sn/tu-thuc-gap-tien-truyen-co-tich-viet-nam-ac-sac-sn_1.jpg', 0);
INSERT INTO `images` VALUES (182, 54, '/img/product_imgs/tu-thuc-gap-tien-truyen-co-tich-viet-nam-ac-sac-sn/tu-thuc-gap-tien-truyen-co-tich-viet-nam-ac-sac-sn_2.jpg', 0);
INSERT INTO `images` VALUES (183, 54, '/img/product_imgs/tu-thuc-gap-tien-truyen-co-tich-viet-nam-ac-sac-sn/tu-thuc-gap-tien-truyen-co-tich-viet-nam-ac-sac-sn_3.jpg', 0);
INSERT INTO `images` VALUES (184, 55, '/img/product_imgs/ksd-hethuong-dan-hoc-tot-tieng-anh-12/ksd-hethuong-dan-hoc-tot-tieng-anh-12_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (185, 55, '/img/product_imgs/ksd-hethuong-dan-hoc-tot-tieng-anh-12/ksd-hethuong-dan-hoc-tot-tieng-anh-12_1.jpg', 0);
INSERT INTO `images` VALUES (186, 56, '/img/product_imgs/ksd-heton-luyen-cap-toc-mon-ngu-van-ky-thi-9-vao-lop-10-thpt/ksd-heton-luyen-cap-toc-mon-ngu-van-ky-thi-9-vao-lop-10-thpt_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (187, 56, '/img/product_imgs/ksd-heton-luyen-cap-toc-mon-ngu-van-ky-thi-9-vao-lop-10-thpt/ksd-heton-luyen-cap-toc-mon-ngu-van-ky-thi-9-vao-lop-10-thpt_1.jpg', 0);
INSERT INTO `images` VALUES (188, 57, '/img/product_imgs/100-bai-van-mau-lop-9/100-bai-van-mau-lop-9_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (189, 57, '/img/product_imgs/100-bai-van-mau-lop-9/100-bai-van-mau-lop-9_1.jpg', 0);
INSERT INTO `images` VALUES (190, 58, '/img/product_imgs/150-bai-van-hay-10-dung-chung-3-bo/150-bai-van-hay-10-dung-chung-3-bo_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (191, 58, '/img/product_imgs/150-bai-van-hay-10-dung-chung-3-bo/150-bai-van-hay-10-dung-chung-3-bo_1.jpg', 0);
INSERT INTO `images` VALUES (192, 59, '/img/product_imgs/150-bai-van-hay-5-theo-ct-gdpt-moi/150-bai-van-hay-5-theo-ct-gdpt-moi_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (193, 59, '/img/product_imgs/150-bai-van-hay-5-theo-ct-gdpt-moi/150-bai-van-hay-5-theo-ct-gdpt-moi_1.jpg', 0);
INSERT INTO `images` VALUES (194, 60, '/img/product_imgs/150-bai-van-hay-7-dung-chung-cac-bo-sgk-hien-hanh/150-bai-van-hay-7-dung-chung-cac-bo-sgk-hien-hanh_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (195, 60, '/img/product_imgs/150-bai-van-hay-7-dung-chung-cac-bo-sgk-hien-hanh/150-bai-van-hay-7-dung-chung-cac-bo-sgk-hien-hanh_1.jpg', 0);
INSERT INTO `images` VALUES (196, 61, '/img/product_imgs/150-bai-van-hay-lop-11-bs-theo-chuong-trinh-gdpt-moi/150-bai-van-hay-lop-11-bs-theo-chuong-trinh-gdpt-moi_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (197, 61, '/img/product_imgs/150-bai-van-hay-lop-11-bs-theo-chuong-trinh-gdpt-moi/150-bai-van-hay-lop-11-bs-theo-chuong-trinh-gdpt-moi_1.jpg', 0);
INSERT INTO `images` VALUES (198, 62, '/img/product_imgs/150-bai-van-hay-lop-11-dung-chung-cho-cac-bo-sgk-hien-hanh/150-bai-van-hay-lop-11-dung-chung-cho-cac-bo-sgk-hien-hanh_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (199, 62, '/img/product_imgs/150-bai-van-hay-lop-11-dung-chung-cho-cac-bo-sgk-hien-hanh/150-bai-van-hay-lop-11-dung-chung-cho-cac-bo-sgk-hien-hanh_1.jpg', 0);
INSERT INTO `images` VALUES (200, 63, '/img/product_imgs/150-bai-van-hay-lop-3-dung-chung-cho-cac-bo-sgk-hien-hanh/150-bai-van-hay-lop-3-dung-chung-cho-cac-bo-sgk-hien-hanh_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (201, 63, '/img/product_imgs/150-bai-van-hay-lop-3-dung-chung-cho-cac-bo-sgk-hien-hanh/150-bai-van-hay-lop-3-dung-chung-cho-cac-bo-sgk-hien-hanh_1.jpg', 0);
INSERT INTO `images` VALUES (202, 64, '/img/product_imgs/207-e-va-bai-van-hay-5-dung-chung-cac-bo-sgk-hien-hanh/207-e-va-bai-van-hay-5-dung-chung-cac-bo-sgk-hien-hanh_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (203, 64, '/img/product_imgs/207-e-va-bai-van-hay-5-dung-chung-cac-bo-sgk-hien-hanh/207-e-va-bai-van-hay-5-dung-chung-cac-bo-sgk-hien-hanh_1.jpg', 0);
INSERT INTO `images` VALUES (204, 65, '/img/product_imgs/ksd-893535263050nha-co-5-nang-dau-t13/ksd-893535263050nha-co-5-nang-dau-t13_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (205, 65, '/img/product_imgs/ksd-893535263050nha-co-5-nang-dau-t13/ksd-893535263050nha-co-5-nang-dau-t13_1.jpg', 0);
INSERT INTO `images` VALUES (206, 66, '/img/product_imgs/ksd-978604233938slam-dunk-t22-deluxe-edition/ksd-978604233938slam-dunk-t22-deluxe-edition_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (207, 66, '/img/product_imgs/ksd-978604233938slam-dunk-t22-deluxe-edition/ksd-978604233938slam-dunk-t22-deluxe-edition_1.jpg', 0);
INSERT INTO `images` VALUES (208, 67, '/img/product_imgs/13-gio-sang/13-gio-sang_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (209, 67, '/img/product_imgs/13-gio-sang/13-gio-sang_1.jpg', 0);
INSERT INTO `images` VALUES (210, 67, '/img/product_imgs/13-gio-sang/13-gio-sang_2.jpg', 0);
INSERT INTO `images` VALUES (211, 68, '/img/product_imgs/astro-boy-atom-cau-be-tay-sat-t8/astro-boy-atom-cau-be-tay-sat-t8_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (212, 68, '/img/product_imgs/astro-boy-atom-cau-be-tay-sat-t8/astro-boy-atom-cau-be-tay-sat-t8_1.jpg', 0);
INSERT INTO `images` VALUES (213, 68, '/img/product_imgs/astro-boy-atom-cau-be-tay-sat-t8/astro-boy-atom-cau-be-tay-sat-t8_2.jpg', 0);
INSERT INTO `images` VALUES (214, 68, '/img/product_imgs/astro-boy-atom-cau-be-tay-sat-t8/astro-boy-atom-cau-be-tay-sat-t8_3.jpg', 0);
INSERT INTO `images` VALUES (215, 69, '/img/product_imgs/ban-sach-tranh-hang-xom-cua-toi-totoro/ban-sach-tranh-hang-xom-cua-toi-totoro_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (216, 69, '/img/product_imgs/ban-sach-tranh-hang-xom-cua-toi-totoro/ban-sach-tranh-hang-xom-cua-toi-totoro_1.jpg', 0);
INSERT INTO `images` VALUES (217, 69, '/img/product_imgs/ban-sach-tranh-hang-xom-cua-toi-totoro/ban-sach-tranh-hang-xom-cua-toi-totoro_2.jpg', 0);
INSERT INTO `images` VALUES (218, 70, '/img/product_imgs/bang-xep-hang-quan-vuong-t15/bang-xep-hang-quan-vuong-t15_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (219, 70, '/img/product_imgs/bang-xep-hang-quan-vuong-t15/bang-xep-hang-quan-vuong-t15_1.jpg', 0);
INSERT INTO `images` VALUES (220, 71, '/img/product_imgs/binh-minh-u-uan-t7/binh-minh-u-uan-t7_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (221, 71, '/img/product_imgs/binh-minh-u-uan-t7/binh-minh-u-uan-t7_1.jpg', 0);
INSERT INTO `images` VALUES (222, 72, '/img/product_imgs/blue-box-t12/blue-box-t12_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (223, 72, '/img/product_imgs/blue-box-t12/blue-box-t12_1.jpg', 0);
INSERT INTO `images` VALUES (224, 73, '/img/product_imgs/blue-lock-t10/blue-lock-t10_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (225, 73, '/img/product_imgs/blue-lock-t10/blue-lock-t10_1.jpg', 0);
INSERT INTO `images` VALUES (226, 74, '/img/product_imgs/blue-lock-t11/blue-lock-t11_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (227, 74, '/img/product_imgs/blue-lock-t11/blue-lock-t11_1.jpg', 0);
INSERT INTO `images` VALUES (228, 75, '/img/product_imgs/van-hoc-yeu-lai-tu-au-nghe-thuat-trong-cac-tac-pham-van-xuoi/van-hoc-yeu-lai-tu-au-nghe-thuat-trong-cac-tac-pham-van-xuoi_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (229, 75, '/img/product_imgs/van-hoc-yeu-lai-tu-au-nghe-thuat-trong-cac-tac-pham-van-xuoi/van-hoc-yeu-lai-tu-au-nghe-thuat-trong-cac-tac-pham-van-xuoi_1.jpg', 0);
INSERT INTO `images` VALUES (230, 75, '/img/product_imgs/van-hoc-yeu-lai-tu-au-nghe-thuat-trong-cac-tac-pham-van-xuoi/van-hoc-yeu-lai-tu-au-nghe-thuat-trong-cac-tac-pham-van-xuoi_2.jpg', 0);
INSERT INTO `images` VALUES (231, 75, '/img/product_imgs/van-hoc-yeu-lai-tu-au-nghe-thuat-trong-cac-tac-pham-van-xuoi/van-hoc-yeu-lai-tu-au-nghe-thuat-trong-cac-tac-pham-van-xuoi_3.jpg', 0);
INSERT INTO `images` VALUES (232, 75, '/img/product_imgs/van-hoc-yeu-lai-tu-au-nghe-thuat-trong-cac-tac-pham-van-xuoi/van-hoc-yeu-lai-tu-au-nghe-thuat-trong-cac-tac-pham-van-xuoi_4.jpg', 0);
INSERT INTO `images` VALUES (233, 76, '/img/product_imgs/manifest-tro-thanh-con-cung-cua-vu-tru/manifest-tro-thanh-con-cung-cua-vu-tru_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (234, 76, '/img/product_imgs/manifest-tro-thanh-con-cung-cua-vu-tru/manifest-tro-thanh-con-cung-cua-vu-tru_1.jpg', 0);
INSERT INTO `images` VALUES (235, 76, '/img/product_imgs/manifest-tro-thanh-con-cung-cua-vu-tru/manifest-tro-thanh-con-cung-cua-vu-tru_2.jpg', 0);
INSERT INTO `images` VALUES (236, 77, '/img/product_imgs/kiem-tien-la-ky-nang-giu-tien-la-ky-luat-au-tu-la-nghe-thuat/kiem-tien-la-ky-nang-giu-tien-la-ky-luat-au-tu-la-nghe-thuat_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (237, 77, '/img/product_imgs/kiem-tien-la-ky-nang-giu-tien-la-ky-luat-au-tu-la-nghe-thuat/kiem-tien-la-ky-nang-giu-tien-la-ky-luat-au-tu-la-nghe-thuat_1.jpg', 0);
INSERT INTO `images` VALUES (238, 77, '/img/product_imgs/kiem-tien-la-ky-nang-giu-tien-la-ky-luat-au-tu-la-nghe-thuat/kiem-tien-la-ky-nang-giu-tien-la-ky-luat-au-tu-la-nghe-thuat_2.jpg', 0);
INSERT INTO `images` VALUES (239, 77, '/img/product_imgs/kiem-tien-la-ky-nang-giu-tien-la-ky-luat-au-tu-la-nghe-thuat/kiem-tien-la-ky-nang-giu-tien-la-ky-luat-au-tu-la-nghe-thuat_3.jpg', 0);
INSERT INTO `images` VALUES (240, 77, '/img/product_imgs/kiem-tien-la-ky-nang-giu-tien-la-ky-luat-au-tu-la-nghe-thuat/kiem-tien-la-ky-nang-giu-tien-la-ky-luat-au-tu-la-nghe-thuat_4.jpg', 0);
INSERT INTO `images` VALUES (241, 77, '/img/product_imgs/kiem-tien-la-ky-nang-giu-tien-la-ky-luat-au-tu-la-nghe-thuat/kiem-tien-la-ky-nang-giu-tien-la-ky-luat-au-tu-la-nghe-thuat_5.jpg', 0);
INSERT INTO `images` VALUES (242, 78, '/img/product_imgs/chien-thang-con-quy-trong-ban-sach-tinh-gon/chien-thang-con-quy-trong-ban-sach-tinh-gon_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (243, 78, '/img/product_imgs/chien-thang-con-quy-trong-ban-sach-tinh-gon/chien-thang-con-quy-trong-ban-sach-tinh-gon_1.jpg', 0);
INSERT INTO `images` VALUES (244, 78, '/img/product_imgs/chien-thang-con-quy-trong-ban-sach-tinh-gon/chien-thang-con-quy-trong-ban-sach-tinh-gon_2.jpg', 0);
INSERT INTO `images` VALUES (245, 78, '/img/product_imgs/chien-thang-con-quy-trong-ban-sach-tinh-gon/chien-thang-con-quy-trong-ban-sach-tinh-gon_3.jpg', 0);
INSERT INTO `images` VALUES (246, 78, '/img/product_imgs/chien-thang-con-quy-trong-ban-sach-tinh-gon/chien-thang-con-quy-trong-ban-sach-tinh-gon_4.jpg', 0);
INSERT INTO `images` VALUES (247, 78, '/img/product_imgs/chien-thang-con-quy-trong-ban-sach-tinh-gon/chien-thang-con-quy-trong-ban-sach-tinh-gon_5.jpg', 0);
INSERT INTO `images` VALUES (248, 78, '/img/product_imgs/chien-thang-con-quy-trong-ban-sach-tinh-gon/chien-thang-con-quy-trong-ban-sach-tinh-gon_6.jpg', 0);
INSERT INTO `images` VALUES (249, 78, '/img/product_imgs/chien-thang-con-quy-trong-ban-sach-tinh-gon/chien-thang-con-quy-trong-ban-sach-tinh-gon_7.jpg', 0);
INSERT INTO `images` VALUES (250, 79, '/img/product_imgs/atomic-habits-thay-oi-ti-hon-hieu-qua-bat-ngo-tai-ban-nam-2026/atomic-habits-thay-oi-ti-hon-hieu-qua-bat-ngo-tai-ban-nam-2026_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (251, 79, '/img/product_imgs/atomic-habits-thay-oi-ti-hon-hieu-qua-bat-ngo-tai-ban-nam-2026/atomic-habits-thay-oi-ti-hon-hieu-qua-bat-ngo-tai-ban-nam-2026_1.jpg', 0);
INSERT INTO `images` VALUES (252, 79, '/img/product_imgs/atomic-habits-thay-oi-ti-hon-hieu-qua-bat-ngo-tai-ban-nam-2026/atomic-habits-thay-oi-ti-hon-hieu-qua-bat-ngo-tai-ban-nam-2026_2.jpg', 0);
INSERT INTO `images` VALUES (253, 79, '/img/product_imgs/atomic-habits-thay-oi-ti-hon-hieu-qua-bat-ngo-tai-ban-nam-2026/atomic-habits-thay-oi-ti-hon-hieu-qua-bat-ngo-tai-ban-nam-2026_3.jpg', 0);
INSERT INTO `images` VALUES (254, 80, '/img/product_imgs/the-serenity-passport-kham-pha-nghe-thuat-song-can-bang-cua-30-nen-van-hoa/the-serenity-passport-kham-pha-nghe-thuat-song-can-bang-cua-30-nen-van-hoa_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (255, 80, '/img/product_imgs/the-serenity-passport-kham-pha-nghe-thuat-song-can-bang-cua-30-nen-van-hoa/the-serenity-passport-kham-pha-nghe-thuat-song-can-bang-cua-30-nen-van-hoa_1.jpg', 0);
INSERT INTO `images` VALUES (256, 80, '/img/product_imgs/the-serenity-passport-kham-pha-nghe-thuat-song-can-bang-cua-30-nen-van-hoa/the-serenity-passport-kham-pha-nghe-thuat-song-can-bang-cua-30-nen-van-hoa_2.jpg', 0);
INSERT INTO `images` VALUES (257, 81, '/img/product_imgs/tu-duy-ra-quyet-inh/tu-duy-ra-quyet-inh_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (258, 81, '/img/product_imgs/tu-duy-ra-quyet-inh/tu-duy-ra-quyet-inh_1.jpg', 0);
INSERT INTO `images` VALUES (259, 81, '/img/product_imgs/tu-duy-ra-quyet-inh/tu-duy-ra-quyet-inh_2.jpg', 0);
INSERT INTO `images` VALUES (260, 81, '/img/product_imgs/tu-duy-ra-quyet-inh/tu-duy-ra-quyet-inh_3.jpg', 0);
INSERT INTO `images` VALUES (261, 82, '/img/product_imgs/triet-ly-co-nhan/triet-ly-co-nhan_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (262, 82, '/img/product_imgs/triet-ly-co-nhan/triet-ly-co-nhan_1.jpg', 0);
INSERT INTO `images` VALUES (263, 82, '/img/product_imgs/triet-ly-co-nhan/triet-ly-co-nhan_2.jpg', 0);
INSERT INTO `images` VALUES (264, 82, '/img/product_imgs/triet-ly-co-nhan/triet-ly-co-nhan_3.jpg', 0);
INSERT INTO `images` VALUES (265, 82, '/img/product_imgs/triet-ly-co-nhan/triet-ly-co-nhan_4.jpg', 0);
INSERT INTO `images` VALUES (266, 82, '/img/product_imgs/triet-ly-co-nhan/triet-ly-co-nhan_5.jpg', 0);
INSERT INTO `images` VALUES (267, 83, '/img/product_imgs/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (268, 83, '/img/product_imgs/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc_1.jpg', 0);
INSERT INTO `images` VALUES (269, 83, '/img/product_imgs/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc_2.jpg', 0);
INSERT INTO `images` VALUES (270, 83, '/img/product_imgs/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc_3.jpg', 0);
INSERT INTO `images` VALUES (271, 83, '/img/product_imgs/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc_4.jpg', 0);
INSERT INTO `images` VALUES (272, 83, '/img/product_imgs/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc_5.jpg', 0);
INSERT INTO `images` VALUES (273, 83, '/img/product_imgs/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc_6.jpg', 0);
INSERT INTO `images` VALUES (274, 83, '/img/product_imgs/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc/hustle-the-he-moi-nang-suat-nhung-khong-kiet-suc_7.jpg', 0);
INSERT INTO `images` VALUES (275, 84, '/img/product_imgs/lam-chu-cam-xuc-lam-chu-cuoc-oi/lam-chu-cam-xuc-lam-chu-cuoc-oi_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (276, 84, '/img/product_imgs/lam-chu-cam-xuc-lam-chu-cuoc-oi/lam-chu-cam-xuc-lam-chu-cuoc-oi_1.jpg', 0);
INSERT INTO `images` VALUES (277, 84, '/img/product_imgs/lam-chu-cam-xuc-lam-chu-cuoc-oi/lam-chu-cam-xuc-lam-chu-cuoc-oi_2.jpg', 0);
INSERT INTO `images` VALUES (278, 84, '/img/product_imgs/lam-chu-cam-xuc-lam-chu-cuoc-oi/lam-chu-cam-xuc-lam-chu-cuoc-oi_3.jpg', 0);
INSERT INTO `images` VALUES (279, 85, '/img/product_imgs/an-dam-tieng-anh-perfect-english-conversation-tat-tan-tat-ve-hoi-thoai-tieng-anh-thong-dung/an-dam-tieng-anh-perfect-english-conversation-tat-tan-tat-ve-hoi-thoai-tieng-anh-thong-dung_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (280, 85, '/img/product_imgs/an-dam-tieng-anh-perfect-english-conversation-tat-tan-tat-ve-hoi-thoai-tieng-anh-thong-dung/an-dam-tieng-anh-perfect-english-conversation-tat-tan-tat-ve-hoi-thoai-tieng-anh-thong-dung_1.jpg', 0);
INSERT INTO `images` VALUES (281, 86, '/img/product_imgs/an-dam-tieng-anh-perfect-english-vocabulary-tat-tan-tat-ve-tu-vung-tieng-anh-gen-z/an-dam-tieng-anh-perfect-english-vocabulary-tat-tan-tat-ve-tu-vung-tieng-anh-gen-z_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (282, 86, '/img/product_imgs/an-dam-tieng-anh-perfect-english-vocabulary-tat-tan-tat-ve-tu-vung-tieng-anh-gen-z/an-dam-tieng-anh-perfect-english-vocabulary-tat-tan-tat-ve-tu-vung-tieng-anh-gen-z_1.jpg', 0);
INSERT INTO `images` VALUES (283, 87, '/img/product_imgs/35-e-thi-thu-ky-thi-tot-nghiep-thpt-mon-tieng-anh/35-e-thi-thu-ky-thi-tot-nghiep-thpt-mon-tieng-anh_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (284, 87, '/img/product_imgs/35-e-thi-thu-ky-thi-tot-nghiep-thpt-mon-tieng-anh/35-e-thi-thu-ky-thi-tot-nghiep-thpt-mon-tieng-anh_1.jpg', 0);
INSERT INTO `images` VALUES (285, 88, '/img/product_imgs/4000-tu-vung-tieng-anh-thiet-yeu-tap-1/4000-tu-vung-tieng-anh-thiet-yeu-tap-1_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (286, 88, '/img/product_imgs/4000-tu-vung-tieng-anh-thiet-yeu-tap-1/4000-tu-vung-tieng-anh-thiet-yeu-tap-1_1.jpg', 0);
INSERT INTO `images` VALUES (287, 89, '/img/product_imgs/4000-tu-vung-tieng-anh-thiet-yeu-tap-2/4000-tu-vung-tieng-anh-thiet-yeu-tap-2_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (288, 89, '/img/product_imgs/4000-tu-vung-tieng-anh-thiet-yeu-tap-2/4000-tu-vung-tieng-anh-thiet-yeu-tap-2_1.jpg', 0);
INSERT INTO `images` VALUES (289, 90, '/img/product_imgs/55-bo-e-tieng-viet-lop-2/55-bo-e-tieng-viet-lop-2_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (290, 90, '/img/product_imgs/55-bo-e-tieng-viet-lop-2/55-bo-e-tieng-viet-lop-2_1.jpg', 0);
INSERT INTO `images` VALUES (291, 91, '/img/product_imgs/72-e-bai-tap-nang-cao-tieng-viet-lop-2/72-e-bai-tap-nang-cao-tieng-viet-lop-2_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (292, 91, '/img/product_imgs/72-e-bai-tap-nang-cao-tieng-viet-lop-2/72-e-bai-tap-nang-cao-tieng-viet-lop-2_1.jpg', 0);
INSERT INTO `images` VALUES (293, 92, '/img/product_imgs/abc-toeic-listening-comprehension-revised-updated-kem-scripts-answer-key-cd/abc-toeic-listening-comprehension-revised-updated-kem-scripts-answer-key-cd_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (294, 92, '/img/product_imgs/abc-toeic-listening-comprehension-revised-updated-kem-scripts-answer-key-cd/abc-toeic-listening-comprehension-revised-updated-kem-scripts-answer-key-cd_1.jpg', 0);
INSERT INTO `images` VALUES (295, 93, '/img/product_imgs/access-grade-7-studens-book/access-grade-7-studens-book_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (296, 93, '/img/product_imgs/access-grade-7-studens-book/access-grade-7-studens-book_1.jpg', 0);
INSERT INTO `images` VALUES (297, 94, '/img/product_imgs/access-grade-7-workbook/access-grade-7-workbook_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (298, 94, '/img/product_imgs/access-grade-7-workbook/access-grade-7-workbook_1.jpg', 0);
INSERT INTO `images` VALUES (299, 95, '/img/product_imgs/9h-ta-hoi/9h-ta-hoi_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (300, 95, '/img/product_imgs/9h-ta-hoi/9h-ta-hoi_1.jpg', 0);
INSERT INTO `images` VALUES (301, 96, '/img/product_imgs/co-chuyen-i-dai-co-chuyen-chung-ta-tang-kem-postcard-lang-tu/co-chuyen-i-dai-co-chuyen-chung-ta-tang-kem-postcard-lang-tu_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (302, 96, '/img/product_imgs/co-chuyen-i-dai-co-chuyen-chung-ta-tang-kem-postcard-lang-tu/co-chuyen-i-dai-co-chuyen-chung-ta-tang-kem-postcard-lang-tu_1.jpg', 0);
INSERT INTO `images` VALUES (303, 97, '/img/product_imgs/hanh-trinh-nguoi-viet-cau-truc-than-thoai-kinh-ien-trong-sang-tac-an-ban-ky-niem-25-nam/hanh-trinh-nguoi-viet-cau-truc-than-thoai-kinh-ien-trong-sang-tac-an-ban-ky-niem-25-nam_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (304, 97, '/img/product_imgs/hanh-trinh-nguoi-viet-cau-truc-than-thoai-kinh-ien-trong-sang-tac-an-ban-ky-niem-25-nam/hanh-trinh-nguoi-viet-cau-truc-than-thoai-kinh-ien-trong-sang-tac-an-ban-ky-niem-25-nam_1.jpg', 0);
INSERT INTO `images` VALUES (305, 98, '/img/product_imgs/moi-tu-la-mot-chu-chim-ang-cho-ta-day-hot/moi-tu-la-mot-chu-chim-ang-cho-ta-day-hot_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (306, 98, '/img/product_imgs/moi-tu-la-mot-chu-chim-ang-cho-ta-day-hot/moi-tu-la-mot-chu-chim-ang-cho-ta-day-hot_1.jpg', 0);
INSERT INTO `images` VALUES (307, 99, '/img/product_imgs/my-hoc-cua-nguyen-du/my-hoc-cua-nguyen-du_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (308, 99, '/img/product_imgs/my-hoc-cua-nguyen-du/my-hoc-cua-nguyen-du_1.jpg', 0);
INSERT INTO `images` VALUES (309, 100, '/img/product_imgs/nghe-thuat-noi-lai-qua-ngon-ngu-dan-gian-nam-bo/nghe-thuat-noi-lai-qua-ngon-ngu-dan-gian-nam-bo_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (310, 100, '/img/product_imgs/nghe-thuat-noi-lai-qua-ngon-ngu-dan-gian-nam-bo/nghe-thuat-noi-lai-qua-ngon-ngu-dan-gian-nam-bo_1.jpg', 0);
INSERT INTO `images` VALUES (311, 101, '/img/product_imgs/sanctify-tap-1/sanctify-tap-1_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (312, 101, '/img/product_imgs/sanctify-tap-1/sanctify-tap-1_1.jpg', 0);
INSERT INTO `images` VALUES (313, 102, '/img/product_imgs/sanctify-tap-3/sanctify-tap-3_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (314, 102, '/img/product_imgs/sanctify-tap-3/sanctify-tap-3_1.jpg', 0);
INSERT INTO `images` VALUES (315, 103, '/img/product_imgs/so-tay-sua-loi-hanh-van-tai-ban-nam-2021/so-tay-sua-loi-hanh-van-tai-ban-nam-2021_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (316, 103, '/img/product_imgs/so-tay-sua-loi-hanh-van-tai-ban-nam-2021/so-tay-sua-loi-hanh-van-tai-ban-nam-2021_1.jpg', 0);
INSERT INTO `images` VALUES (317, 104, '/img/product_imgs/so-tay-sua-loi-hanh-van-loi-ngu-phap-trong-cau-co-trang-ngu-mo-au-tai-ban-nam-2024/so-tay-sua-loi-hanh-van-loi-ngu-phap-trong-cau-co-trang-ngu-mo-au-tai-ban-nam-2024_thumbnail.jpg', 1);
INSERT INTO `images` VALUES (318, 104, '/img/product_imgs/so-tay-sua-loi-hanh-van-loi-ngu-phap-trong-cau-co-trang-ngu-mo-au-tai-ban-nam-2024/so-tay-sua-loi-hanh-van-loi-ngu-phap-trong-cau-co-trang-ngu-mo-au-tai-ban-nam-2024_1.jpg', 0);
INSERT INTO `images` VALUES (319, 109, 'https://res.cloudinary.com/dwjztnzgv/image/upload/v1780823146/bookstore/products/ionvxupqccfyqwfuee0h.jpg', 1);
INSERT INTO `images` VALUES (321, 109, 'https://res.cloudinary.com/dwjztnzgv/image/upload/v1780823163/bookstore/products/fvmu7zljgajnrmknpyon.png', 0);

-- ----------------------------
-- Table structure for invoice_details
-- ----------------------------
DROP TABLE IF EXISTS `invoice_details`;
CREATE TABLE `invoice_details`  (
  `invoice_id` int(10) UNSIGNED NOT NULL,
  `b_id` int(10) UNSIGNED NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `unit_price` decimal(38, 2) NULL DEFAULT NULL,
  PRIMARY KEY (`invoice_id`, `b_id`) USING BTREE,
  INDEX `b_id`(`b_id`) USING BTREE,
  CONSTRAINT `invoice_details_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`invoice_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `invoice_details_ibfk_2` FOREIGN KEY (`b_id`) REFERENCES `books` (`b_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of invoice_details
-- ----------------------------
INSERT INTO `invoice_details` VALUES (238, 4, 1, 56960.00);
INSERT INTO `invoice_details` VALUES (239, 3, 1, 88400.00);
INSERT INTO `invoice_details` VALUES (240, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (241, 3, 2, 88400.00);
INSERT INTO `invoice_details` VALUES (242, 35, 1, 118150.00);
INSERT INTO `invoice_details` VALUES (243, 4, 1, 56960.00);
INSERT INTO `invoice_details` VALUES (244, 4, 1, 56960.00);
INSERT INTO `invoice_details` VALUES (245, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (246, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (247, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (248, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (249, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (250, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (251, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (252, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (253, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (254, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (255, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (256, 3, 1, 88400.00);
INSERT INTO `invoice_details` VALUES (256, 37, 1, 219000.00);
INSERT INTO `invoice_details` VALUES (257, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (258, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (259, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (260, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (261, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (262, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (263, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (264, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (265, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (266, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (267, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (268, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (269, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (270, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (271, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (272, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (273, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (274, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (275, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (276, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (277, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (278, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (279, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (280, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (281, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (282, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (283, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (284, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (285, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (286, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (287, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (288, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (289, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (290, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (291, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (292, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (293, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (294, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (295, 1, 2, 79000.00);
INSERT INTO `invoice_details` VALUES (296, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (297, 1, 1, 79000.00);
INSERT INTO `invoice_details` VALUES (298, 1, 2, 79000.00);

-- ----------------------------
-- Table structure for invoices
-- ----------------------------
DROP TABLE IF EXISTS `invoices`;
CREATE TABLE `invoices`  (
  `invoice_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `uid` int(10) UNSIGNED NOT NULL,
  `recipient_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `recipient_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `order_date` datetime NOT NULL,
  `status` enum('Pending','Shipping','Completed','Cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_fee` decimal(38, 2) NULL DEFAULT NULL,
  `completion_date` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`invoice_id`) USING BTREE,
  INDEX `idx_invoice_status_date`(`status`, `order_date`) USING BTREE,
  INDEX `idx_order_date`(`order_date`) USING BTREE,
  INDEX `uid`(`uid`) USING BTREE,
  CONSTRAINT `invoices_ibfk_1` FOREIGN KEY (`uid`) REFERENCES `users` (`uid`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 299 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of invoices
-- ----------------------------
INSERT INTO `invoices` VALUES (161, 3, 'Phạm Quang Cẩm', '0934567890', '789 Lý Thái Tổ, Quận 5, TP.HCM', '2024-12-03 10:30:00', 'Completed', 55000.00, '2026-06-07 01:20:55');
INSERT INTO `invoices` VALUES (162, 4, 'Lê Minh Duy', '0945678901', '101 Nguyễn Hữu Cảnh, Quận 10, TP.HCM', '2024-12-04 11:45:00', 'Completed', 60000.00, '2024-12-05 14:20:00');
INSERT INTO `invoices` VALUES (164, 6, 'Hoàng Thị Hoa', '0967890123', '303 Đường 3/2, Quận 11, TP.HCM', '2024-12-06 13:10:00', 'Completed', 45000.00, '2024-12-07 15:25:00');
INSERT INTO `invoices` VALUES (165, 7, 'Nguyễn Hữu Giang', '0978901234', '404 Lê Đại Hành, Quận 12, TP.HCM', '2024-12-07 14:30:00', 'Pending', 50000.00, NULL);
INSERT INTO `invoices` VALUES (166, 8, 'Trần Minh Hải', '0989012345', '505 Đỗ Ngọc Thạnh, Quận 4, TP.HCM', '2024-12-08 15:50:00', 'Completed', 53000.00, '2024-12-09 16:00:00');
INSERT INTO `invoices` VALUES (167, 9, 'Phạm Minh Thành', '0990123456', '606 Cộng Hòa, Quận Tân Bình, TP.HCM', '2024-12-09 16:20:00', 'Pending', 49000.00, NULL);
INSERT INTO `invoices` VALUES (168, 10, 'Lê Quang Mạnh', '0912345678', '707 Lê Trọng Tấn, Quận Gò Vấp, TP.HCM', '2024-12-10 17:00:00', 'Completed', 56000.00, '2024-12-11 17:30:00');
INSERT INTO `invoices` VALUES (169, 11, 'Vũ Quang Khanh', '0923456789', '808 Bà Hạt, Quận 1, TP.HCM', '2024-12-11 18:10:00', 'Pending', 58000.00, NULL);
INSERT INTO `invoices` VALUES (170, 12, 'Hoàng Thị Linh', '0934567890', '909 Nguyễn Văn Cừ, Quận 3, TP.HCM', '2024-12-12 19:20:00', 'Completed', 59000.00, '2024-12-13 20:40:00');
INSERT INTO `invoices` VALUES (171, 13, 'Nguyễn Duy Mai', '0945678901', '1010 Trường Chinh, Quận Tân Phú, TP.HCM', '2024-12-13 20:30:00', 'Pending', 54000.00, NULL);
INSERT INTO `invoices` VALUES (172, 14, 'Trần Quang Ngọc', '0956789012', '1111 Lý Tự Trọng, Quận Bình Thạnh, TP.HCM', '2024-12-14 21:00:00', 'Completed', 51000.00, '2024-12-15 22:15:00');
INSERT INTO `invoices` VALUES (173, 15, 'Phạm Duy Thủ', '0967890123', '1212 Phan Xích Long, Quận Phú Nhuận, TP.HCM', '2024-12-15 22:30:00', 'Pending', 55000.00, NULL);
INSERT INTO `invoices` VALUES (174, 16, 'Lê Thị Hoa', '0978901234', '1313 Nguyễn Đình Chiểu, Quận 2, TP.HCM', '2024-12-16 23:00:00', 'Completed', 47000.00, '2024-12-17 23:30:00');
INSERT INTO `invoices` VALUES (175, 17, 'Vũ Thị Q', '0989012345', '1414 Cách Mạng Tháng 8, Quận 10, TP.HCM', '2024-12-17 00:00:00', 'Pending', 49000.00, NULL);
INSERT INTO `invoices` VALUES (176, 18, 'Hoàng Duy Hải', '0990123456', '1515 Hòa Hảo, Quận 6, TP.HCM', '2024-12-18 01:00:00', 'Completed', 56000.00, '2024-12-19 01:15:00');
INSERT INTO `invoices` VALUES (177, 19, 'Nguyễn Minh Sang', '0912345678', '1616 Trần Hưng Đạo, Quận 8, TP.HCM', '2024-12-19 02:00:00', 'Pending', 50000.00, NULL);
INSERT INTO `invoices` VALUES (178, 20, 'Trần Duy Tường', '0923456789', '1717 Võ Thị Sáu, Quận 5, TP.HCM', '2024-12-20 03:00:00', 'Completed', 52000.00, '2024-12-21 03:45:00');
INSERT INTO `invoices` VALUES (179, 21, 'Nguyễn Hương Mai', '0990123456', '4000 Lê Lợi, Quận 1, TP.HCM', '2024-12-31 23:59:59', 'Completed', 60000.00, '2025-01-01 00:00:00');
INSERT INTO `invoices` VALUES (180, 22, 'Lê Thị Thanh', '0912345678', '505 Phạm Ngọc Thạch, Quận 6, TP.HCM', '2024-12-21 04:15:00', 'Pending', 51000.00, NULL);
INSERT INTO `invoices` VALUES (181, 23, 'Trần Quang Hưng', '0923456789', '606 Nguyễn Tri Phương, Quận 10, TP.HCM', '2024-12-22 05:30:00', 'Completed', 53000.00, '2024-12-23 06:45:00');
INSERT INTO `invoices` VALUES (182, 24, 'Nguyễn Thị Lan', '0934567890', '707 Phan Huy Ích, Quận Tân Bình, TP.HCM', '2024-12-23 06:45:00', 'Pending', 54000.00, NULL);
INSERT INTO `invoices` VALUES (183, 25, 'Phạm Quang Sơn', '0945678901', '808 Trường Sơn, Quận 12, TP.HCM', '2024-12-24 07:00:00', 'Completed', 55000.00, '2024-12-25 08:15:00');
INSERT INTO `invoices` VALUES (184, 26, 'Vũ Minh Tân', '0956789012', '909 Cộng Hòa, Quận Gò Vấp, TP.HCM', '2024-12-25 08:30:00', 'Pending', 56000.00, NULL);
INSERT INTO `invoices` VALUES (185, 27, 'Hoàng Thị Tuyết', '0967890123', '1010 Nguyễn Văn Linh, Quận 7, TP.HCM', '2024-12-26 09:00:00', 'Completed', 57000.00, '2024-12-27 10:30:00');
INSERT INTO `invoices` VALUES (186, 28, 'Nguyễn Quang Hòa', '0978901234', '1111 Lê Văn Sĩ, Quận 3, TP.HCM', '2024-12-27 10:30:00', 'Pending', 48000.00, NULL);
INSERT INTO `invoices` VALUES (187, 29, 'Trần Thị Thanh Tâm', '0989012345', '1212 Nguyễn Huệ, Quận Bình Thạnh, TP.HCM', '2024-12-28 11:45:00', 'Completed', 49000.00, '2024-12-29 12:30:00');
INSERT INTO `invoices` VALUES (188, 30, 'Phạm Minh Thành', '0990123456', '1313 Võ Văn Kiệt, Quận 8, TP.HCM', '2024-12-29 12:00:00', 'Pending', 50000.00, NULL);
INSERT INTO `invoices` VALUES (189, 31, 'Lê Quang Vinh', '0912345678', '1414 Lý Tự Trọng, Quận 1, TP.HCM', '2024-12-30 13:00:00', 'Completed', 52000.00, '2024-12-31 13:45:00');
INSERT INTO `invoices` VALUES (190, 32, 'Nguyễn Thị Mai', '0923456789', '1515 Hoàng Văn Thụ, Quận 10, TP.HCM', '2024-12-31 14:15:00', 'Pending', 53000.00, NULL);
INSERT INTO `invoices` VALUES (191, 33, 'Trần Duy Tường', '0934567890', '1616 Trường Chinh, Quận Tân Phú, TP.HCM', '2025-01-01 15:30:00', 'Completed', 54000.00, '2025-01-02 16:00:00');
INSERT INTO `invoices` VALUES (192, 34, 'Vũ Thị Kim', '0945678901', '1717 Phan Xích Long, Quận Phú Nhuận, TP.HCM', '2025-01-02 16:45:00', 'Pending', 55000.00, NULL);
INSERT INTO `invoices` VALUES (193, 35, 'Phạm Đức An', '0956789012', '1818 Nguyễn Thị Minh Khai, Quận 4, TP.HCM', '2025-01-03 17:30:00', 'Completed', 56000.00, '2025-01-04 18:00:00');
INSERT INTO `invoices` VALUES (194, 36, 'Lê Thị Lan', '0967890123', '1919 Lý Thái Tổ, Quận 5, TP.HCM', '2025-01-04 18:45:00', 'Pending', 57000.00, NULL);
INSERT INTO `invoices` VALUES (195, 37, 'Hoàng Quang Duy', '0978901234', '2020 Cách Mạng Tháng 8, Quận 12, TP.HCM', '2025-01-05 19:30:00', 'Completed', 58000.00, '2025-01-06 20:15:00');
INSERT INTO `invoices` VALUES (196, 38, 'Nguyễn Minh Hải', '0989012345', '2121 Nguyễn Văn Cừ, Quận 3, TP.HCM', '2025-01-06 20:45:00', 'Pending', 59000.00, NULL);
INSERT INTO `invoices` VALUES (197, 39, 'Trần Duy Bình', '0990123456', '2222 Phan Đăng Lưu, Quận Bình Thạnh, TP.HCM', '2025-01-07 21:00:00', 'Completed', 60000.00, '2025-01-08 22:00:00');
INSERT INTO `invoices` VALUES (198, 6, 'Khanh Phan', '192844313', 'Số 184 đường 58 Tiền Giang', '2024-12-26 10:00:00', 'Completed', 46000.00, '2024-12-27 00:00:00');
INSERT INTO `invoices` VALUES (199, 11, 'An Ngo', '930401532', 'Số 776 đường 88 Nghệ An', '2024-12-27 10:00:00', 'Completed', 11000.00, '2024-12-29 00:00:00');
INSERT INTO `invoices` VALUES (200, 7, 'Minh Duong', '497300608', 'Số 729 đường 72 Thái Bình', '2024-01-01 10:00:00', 'Completed', 24000.00, '2024-01-03 00:00:00');
INSERT INTO `invoices` VALUES (201, 12, 'Hung Trinh', '828951720', 'Số 408 đường 25 Bình Định', '2025-12-02 14:52:00', 'Completed', 18000.00, '2025-02-14 00:00:00');
INSERT INTO `invoices` VALUES (202, 4, 'Hoa Tran', '860798598', 'Số 800 đường 38 Quảng Trị', '2024-06-01 09:11:00', 'Cancelled', 18000.00, '2024-01-08 00:00:00');
INSERT INTO `invoices` VALUES (203, 6, 'Tuan Vu', '774269464', 'Số 210 đường 29 Hà Nội', '2025-01-01 18:03:00', 'Completed', 11000.00, '2025-01-02 00:00:00');
INSERT INTO `invoices` VALUES (204, 3, 'Anh Duong', '923324296', 'Số 337 đường 46 Đắk Nông', '2024-01-20 07:30:00', 'Completed', 43000.00, '2024-01-21 00:00:00');
INSERT INTO `invoices` VALUES (205, 20, 'Minh Trinh', '176935457', 'Số 436 đường 40 Sóc Trăng', '2025-09-08 05:27:00', 'Completed', 44000.00, '2025-09-09 00:00:00');
INSERT INTO `invoices` VALUES (207, 16, 'Lan Bui', '656955828', 'Số 477 đường 20 Hà Nội', '2025-10-10 22:40:00', 'Cancelled', 33000.00, '2025-10-12 00:00:00');
INSERT INTO `invoices` VALUES (208, 10, 'Anh Huynh', '590892084', 'Số 554 đường 71 Hải Dương', '2024-12-05 03:18:00', 'Completed', 35000.00, '2024-12-06 00:00:00');
INSERT INTO `invoices` VALUES (209, 14, 'Nhi Do', '916361317', 'Số 513 đường 56 Tiền Giang', '2024-12-10 21:22:00', 'Completed', 26000.00, '2024-12-12 00:00:00');
INSERT INTO `invoices` VALUES (211, 9, 'Duc Huynh', '239797991', 'Số 187 đường 100 Vĩnh Phúc', '2024-05-02 12:40:00', 'Completed', 11000.00, '2024-05-04 00:00:00');
INSERT INTO `invoices` VALUES (212, 18, 'Dieu Trinh', '727982079', 'Số 111 đường 14 Bình Thuận', '2024-04-09 08:32:00', 'Completed', 35000.00, '2024-04-12 00:00:00');
INSERT INTO `invoices` VALUES (213, 11, 'Anh Do', '927078645', 'Số 915 đường 93 Quảng Trị', '2024-12-02 13:45:00', 'Completed', 35000.00, '2024-12-14 00:00:00');
INSERT INTO `invoices` VALUES (214, 16, 'Tuan Duong', '783042013', 'Số 830 đường 11 Khánh Hòa', '2025-02-20 23:40:00', 'Completed', 28000.00, '2025-02-22 00:00:00');
INSERT INTO `invoices` VALUES (215, 3, 'Hoa Do', '637897859', 'Số 626 đường 10 Hải Phòng', '2024-03-02 16:08:00', 'Completed', 22000.00, '2024-03-05 00:00:00');
INSERT INTO `invoices` VALUES (216, 13, 'Huyen Ngoc', '743122695', 'Số 31 đường 91 Nghệ An', '2025-02-24 15:37:00', 'Completed', 24000.00, '2025-02-25 00:00:00');
INSERT INTO `invoices` VALUES (217, 8, 'dan', '558564346', 'Số 31 đường 91 Nghệ An', '2024-03-02 16:08:00', 'Completed', 22000.00, '2024-03-03 00:00:00');
INSERT INTO `invoices` VALUES (218, 6, 'Khanh Phan', '192844313', 'Số 184 đường 58 Tiền Giang', '2025-01-17 23:03:02', 'Completed', 46000.00, '2025-01-18 03:45:00');
INSERT INTO `invoices` VALUES (219, 11, 'An Ngo', '930401532', 'Số 776 đường 88 Nghệ An', '2025-01-17 23:03:02', 'Completed', 11000.00, '2025-01-19 09:15:00');
INSERT INTO `invoices` VALUES (220, 7, 'Minh Duong', '497300608', 'Số 729 đường 72 Thái Bình', '2025-01-17 23:03:02', 'Completed', 24000.00, '2025-01-18 12:30:00');
INSERT INTO `invoices` VALUES (221, 12, 'Hung Trinh', '828951720', 'Số 408 đường 25 Bình Định', '2025-01-17 23:03:02', 'Completed', 18000.00, '2025-02-14 10:45:00');
INSERT INTO `invoices` VALUES (222, 4, 'Hoa Tran', '860798598', 'Số 800 đường 38 Quảng Trị', '2025-01-17 23:03:02', 'Cancelled', 18000.00, '2025-01-20 14:20:00');
INSERT INTO `invoices` VALUES (223, 6, 'Tuan Vu', '774269464', 'Số 210 đường 29 Hà Nội', '2025-01-17 23:03:02', 'Completed', 11000.00, '2025-01-18 16:05:00');
INSERT INTO `invoices` VALUES (224, 3, 'Anh Duong', '923324296', 'Số 337 đường 46 Đắk Nông', '2025-01-17 23:03:02', 'Completed', 43000.00, '2025-01-18 11:50:00');
INSERT INTO `invoices` VALUES (225, 20, 'Minh Trinh', '176935457', 'Số 436 đường 40 Sóc Trăng', '2025-01-17 23:03:02', 'Completed', 44000.00, '2025-09-10 08:00:00');
INSERT INTO `invoices` VALUES (227, 16, 'Lan Bui', '656955828', 'Số 477 đường 20 Hà Nội', '2025-01-17 23:03:02', 'Completed', 33000.00, '2025-10-13 22:35:00');
INSERT INTO `invoices` VALUES (228, 10, 'Anh Huynh', '590892084', 'Số 554 đường 71 Hải Dương', '2025-01-17 23:03:02', 'Completed', 35000.00, '2025-01-18 01:40:00');
INSERT INTO `invoices` VALUES (229, 14, 'Nhi Do', '916361317', 'Số 513 đường 56 Tiền Giang', '2025-01-17 23:03:02', 'Completed', 26000.00, '2025-01-18 15:25:00');
INSERT INTO `invoices` VALUES (231, 9, 'Duc Huynh', '239797991', 'Số 187 đường 100 Vĩnh Phúc', '2025-01-17 23:03:02', 'Completed', 11000.00, '2025-01-19 17:40:00');
INSERT INTO `invoices` VALUES (232, 18, 'Dieu Trinh', '727982079', 'Số 111 đường 14 Bình Thuận', '2025-01-17 23:03:02', 'Completed', 35000.00, '2025-01-18 13:30:00');
INSERT INTO `invoices` VALUES (233, 11, 'Anh Do', '927078645', 'Số 915 đường 93 Quảng Trị', '2025-01-17 23:03:02', 'Completed', 35000.00, '2025-01-18 16:55:00');
INSERT INTO `invoices` VALUES (234, 16, 'Tuan Duong', '783042013', 'Số 830 đường 11 Khánh Hòa', '2025-01-17 23:03:02', 'Completed', 28000.00, '2025-02-22 10:10:00');
INSERT INTO `invoices` VALUES (235, 3, 'Hoa Do', '637897859', 'Số 626 đường 10 Hải Phòng', '2025-01-17 23:03:02', 'Completed', 22000.00, '2025-03-06 11:25:00');
INSERT INTO `invoices` VALUES (236, 13, 'Huyen Ngoc', '743122695', 'Số 31 đường 91 Nghệ An', '2025-01-17 23:03:02', 'Cancelled', 24000.00, '2025-02-26 13:00:00');
INSERT INTO `invoices` VALUES (237, 8, 'dan', '558564346', 'Số 31 đường 91 Nghệ An', '2025-01-17 23:03:02', 'Completed', 22000.00, '2025-03-04 09:10:00');
INSERT INTO `invoices` VALUES (238, 58, 'diem', '0939534324', '111, Xã Xuân Lãnh, Huyện Đồng Xuân, Phú Yên', '2026-05-30 14:34:31', 'Cancelled', 41501.00, NULL);
INSERT INTO `invoices` VALUES (239, 58, 'diem', '0939534324', '1, Xã Ngũ Phụng, Huyện đảo Phú Quý, Bình Thuận', '2026-05-30 14:39:47', 'Pending', 41501.00, NULL);
INSERT INTO `invoices` VALUES (240, 13, 'diem', '0939534324', '1, Xã Đồng Kho, Huyện Tánh Linh, Bình Thuận', '2026-05-30 14:43:30', 'Shipping', 41501.00, NULL);
INSERT INTO `invoices` VALUES (241, 58, 'diem', '0939534324', '11, Xã Tân Sơn, Huyện Mai Châu, Hòa Bình', '2026-05-30 14:57:41', 'Pending', 53999.00, NULL);
INSERT INTO `invoices` VALUES (242, 58, 'diem', '0939534324', '11, Xã Đắk Rơ Ông, Huyện Tu Mơ Rông, Kon Tum', '2026-05-30 14:58:06', 'Shipping', 36502.00, NULL);
INSERT INTO `invoices` VALUES (243, 58, 'diem', '0939534324', '111, Xã Tam Thanh, Huyện đảo Phú Quý, Bình Thuận', '2026-05-30 15:08:03', 'Cancelled', 41501.00, NULL);
INSERT INTO `invoices` VALUES (244, 58, 'diem', '0939534324', '1, Thị trấn Chí Thạnh, Huyện Tuy An, Phú Yên', '2026-05-30 15:26:21', 'Cancelled', 41501.00, NULL);
INSERT INTO `invoices` VALUES (245, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-05-30 15:29:03', 'Cancelled', 21001.00, NULL);
INSERT INTO `invoices` VALUES (246, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-05-30 15:31:32', 'Cancelled', 21001.00, NULL);
INSERT INTO `invoices` VALUES (247, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-05-30 15:43:06', 'Cancelled', 21001.00, NULL);
INSERT INTO `invoices` VALUES (248, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-05-30 15:50:52', 'Cancelled', 21001.00, NULL);
INSERT INTO `invoices` VALUES (249, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-05-30 15:58:33', 'Shipping', 21001.00, NULL);
INSERT INTO `invoices` VALUES (250, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-05-30 16:01:41', 'Cancelled', 21001.00, NULL);
INSERT INTO `invoices` VALUES (251, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-05-30 16:02:33', 'Completed', 21001.00, NULL);
INSERT INTO `invoices` VALUES (252, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-05-30 16:17:37', 'Completed', 21001.00, NULL);
INSERT INTO `invoices` VALUES (253, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-05-30 16:18:47', 'Completed', 21001.00, NULL);
INSERT INTO `invoices` VALUES (254, 58, 'diem', '0999888777', '11, Xã Pi Toong, Huyện Mường La, Sơn La', '2026-05-31 19:38:09', 'Completed', 53999.00, NULL);
INSERT INTO `invoices` VALUES (255, 58, 'diem', '0999888777', '22, Xã Tiền Tiến, Huyện Phù Cừ, Hưng Yên', '2026-05-31 19:41:19', 'Cancelled', 53999.00, NULL);
INSERT INTO `invoices` VALUES (256, 58, 'diem', '0999888777', '122, Xã Tống Trân, Huyện Phù Cừ, Hưng Yên', '2026-06-01 09:37:02', 'Cancelled', 53999.00, NULL);
INSERT INTO `invoices` VALUES (257, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-01 10:24:15', 'Shipping', 21001.00, NULL);
INSERT INTO `invoices` VALUES (258, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-01 10:32:29', 'Completed', 21001.00, NULL);
INSERT INTO `invoices` VALUES (259, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-01 10:34:33', 'Completed', 21001.00, NULL);
INSERT INTO `invoices` VALUES (260, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-01 10:36:14', 'Completed', 21001.00, NULL);
INSERT INTO `invoices` VALUES (261, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-01 10:45:06', 'Cancelled', 21001.00, NULL);
INSERT INTO `invoices` VALUES (262, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-01 10:56:03', 'Completed', 21001.00, NULL);
INSERT INTO `invoices` VALUES (263, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-01 10:58:25', 'Cancelled', 21001.00, NULL);
INSERT INTO `invoices` VALUES (264, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-01 10:59:11', 'Completed', 21001.00, NULL);
INSERT INTO `invoices` VALUES (265, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-01 11:02:04', 'Completed', 21001.00, NULL);
INSERT INTO `invoices` VALUES (266, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-01 11:05:27', 'Completed', 21001.00, '2026-06-07 01:32:53');
INSERT INTO `invoices` VALUES (267, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-02 07:07:28', 'Completed', 16500.00, '2026-06-12 17:56:21');
INSERT INTO `invoices` VALUES (268, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-02 07:08:23', 'Completed', 16500.00, NULL);
INSERT INTO `invoices` VALUES (269, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-02 07:11:07', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (270, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-09 17:13:00', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (271, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-09 17:13:55', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (272, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-09 17:16:44', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (273, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-11 06:52:47', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (274, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-11 06:53:58', 'Completed', 16500.00, NULL);
INSERT INTO `invoices` VALUES (275, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-11 16:03:42', 'Completed', 16500.00, NULL);
INSERT INTO `invoices` VALUES (276, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-11 16:13:53', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (277, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-11 16:24:39', 'Completed', 16500.00, '2026-06-11 16:26:32');
INSERT INTO `invoices` VALUES (278, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-11 17:10:53', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (279, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-11 17:26:39', 'Completed', 16500.00, '2026-06-11 17:26:42');
INSERT INTO `invoices` VALUES (280, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-11 17:36:12', 'Completed', 16500.00, '2026-06-11 17:36:16');
INSERT INTO `invoices` VALUES (281, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-11 17:40:19', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (282, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-11 17:42:02', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (283, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-11 17:44:33', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (284, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-12 09:28:34', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (285, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-12 09:30:07', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (286, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-12 09:35:50', 'Completed', 16500.00, '2026-06-12 17:57:04');
INSERT INTO `invoices` VALUES (287, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-13 10:41:53', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (288, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-13 11:01:45', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (289, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-13 11:02:27', 'Completed', 16500.00, '2026-06-13 14:05:07');
INSERT INTO `invoices` VALUES (290, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-14 08:13:39', 'Shipping', 16500.00, NULL);
INSERT INTO `invoices` VALUES (291, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-14 08:14:52', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (292, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-14 08:17:35', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (293, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-14 08:43:18', 'Shipping', 16500.00, NULL);
INSERT INTO `invoices` VALUES (294, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-14 08:44:31', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (295, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-14 08:47:16', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (296, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-14 09:08:11', 'Shipping', 16500.00, NULL);
INSERT INTO `invoices` VALUES (297, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-14 09:09:02', 'Cancelled', 16500.00, NULL);
INSERT INTO `invoices` VALUES (298, 58, 'Nguyễn Thị Diễm', '0987654321', '123 Đường Lê Lợi, Phường Bến Nghé, Quận 1, Hồ Chí Minh', '2026-06-14 09:11:39', 'Cancelled', 16500.00, NULL);

-- ----------------------------
-- Table structure for logs
-- ----------------------------
DROP TABLE IF EXISTS `logs`;
CREATE TABLE `logs`  (
  `log_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `uid` int(11) NULL DEFAULT NULL,
  `session_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ip_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `level` enum('INFO','ALERT','WARNING','DANGER') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `resource` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `action` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_before` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `data_after` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `locked` tinyint(1) NULL DEFAULT 0,
  PRIMARY KEY (`log_id`) USING BTREE,
  INDEX `idx_user_level`(`uid`, `level`) USING BTREE,
  INDEX `idx_resource`(`resource`) USING BTREE,
  INDEX `idx_action`(`action`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1721 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of logs
-- ----------------------------
-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `uid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `gender` enum('male','female','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `dob` date NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `create_at` datetime NULL DEFAULT current_timestamp(),
  `update_at` datetime NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  `verification_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`uid`) USING BTREE,
  UNIQUE INDEX `unq_email`(`email`) USING BTREE,
  UNIQUE INDEX `unq_username`(`username`) USING BTREE,
  UNIQUE INDEX `unq_phone`(`phone`) USING BTREE,
  INDEX `idx_email`(`email`) USING BTREE,
  INDEX `idx_username`(`username`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 97 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (3, 'ThanhDieua', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '2004-02-28', '0907654321', 'thanhdieua@gmail.com', '559e4d3e364f1f38336291398e52049a3ed71eb9ba4191fcbf230d1bf3ed3592', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (4, 'NgocDiem', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '2002-12-20', '0912345678', 'ngocdiem@gmail.com', '4f1511633563a5f7360797002dc29c4adf1f482f0cffb0981d052b10f4877aac', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (6, 'ThinhTran', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '2002-10-20', '0934567890', 'thinhtran@gmail.com', 'e95d381b6cbb01bf5e7d5779b2708ba0a314f56cf3565e9296a45307373222d7', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (7, 'ThinhTrana', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '2004-01-31', '0932109876', 'thinhtrana@gmail.com', 'bb723d89139639d652ccf99c1df2342a21e783f0fff5f2f10ed81dee69024ff8', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (8, 'HoaiPhuong', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '1998-05-15', '0971234567', 'hoaiphuong@gmail.com', '0f50df3c28898f56532af42adae7a295c14cda04c785e2751047090ab2d351ac', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (9, 'MinhQuan', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '2000-09-12', '0982345678', 'minhquan@gmail.com', 'a6bb7955dee174dbf8e9b6460a8dc87a5a902c675d438cb66318d071f066384e', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (10, 'MinhTuan', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1995-03-15', '0902345678', 'minhtuan@gmail.com', '960f05d8d1f13ff4273ffacd00fd30b14c3f2f3dc237dde4ca67c098ef3ad817', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (11, 'HoaMai', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '1998-05-25', '0903456789', 'hoamai@gmail.com', 'a29abf816785c5783a82087e795524553bdb9b4ed8c69374c6ab4b237068aa99', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (12, 'NguyenHieu', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '2000-07-10', '0904567890', 'nguyenhieu@gmail.com', '2a786e6d8ab4267ef7b3a1363d087427562b78918e3c36ea195fecb7d565e495', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (13, 'LanChi', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '1992-02-20', '0905678901', 'lanchi@gmail.com', 'ded5f26ed7bd96a5d824ef9b47c2a617f41df6eb7fbac7c38507c117fa86d205', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (14, 'QuangHieu', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1989-08-30', '0906789012', 'quanghieu@gmail.com', '6530e2dfe72b3b15fad802f77dff920d92920053975ddbdaf82f62e2c3cf8f2d', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (15, 'HieuNhat', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1990-01-01', '0907890123', 'hieunhat@gmail.com', '72dbe47a8a2f0d7a0b48eeafd14fd5d24d4c3d82a88b6fe9b3b8ca850b03a27f', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (16, 'LanChi02', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '1993-10-04', '0908901234', 'lanchi02@gmail.com', 'ff62f14fe1c530226b8e59d77e59ebec583ffedc3d3b8a15f7792223d02538d7', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (17, 'ThaoDuy', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '2001-12-19', '0909012345', 'thaoduy@gmail.com', '7eff9ef741018b42da3165a6eb6d065ce43cd2fddbeba174e1405b62b7922ee1', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (18, 'TuAnh', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '1997-04-06', '0900123456', 'tuanh@gmail.com', '6022812befd917e6bd6f3340cb1e46c2e505da0206088c9fabb6343281af30a1', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (19, 'DatKien', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1995-07-14', '0901234568', 'datkien@gmail.com', 'a98483fd6be76d89cfc43aea1e0a88725fc23d450b5964082579afabac68444a', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (20, 'VuQuang', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1993-11-23', '0902345679', 'vuquang@gmail.com', '9f1fc645c0ea3e1148be5bf5899408fdde8bfbb254f65c5b94307df3aa98be2d', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (21, 'YenBich', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '2002-09-12', '0903456780', 'yenbich@gmail.com', 'f6fa39713db3038220802906e24f937dca170d42e5848454fe907aedb5c725ef', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (22, 'KimChi', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '2001-06-15', '0904567891', 'kimchi@gmail.com', 'c5db62e195f0972af609dbfa414b6caec9ef8101486dd2b9bed783cb61fdbcbf', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (23, 'HoaNguyen', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '1990-11-05', '0905678902', 'hoanguyen@gmail.com', 'a5f97ee81aa22a35eedfe103c09cedcdf5e9d973781b97819f0fa5ace0b097dc', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (24, 'DuongLinh', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1998-04-17', '0906789013', 'duonglinh@gmail.com', '2b42f5388db581fd6544ede408e6d2f197f1c598ae6248cb6cd9b607e807fb1e', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (25, 'ThuyDuong', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '1995-02-12', '0907890124', 'thuyduong@gmail.com', 'e3abde16db2f3e73f85c24636ed4c39aae17650464733dd61daed9d973fa38f0', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (26, 'HoangQuan', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1992-07-22', '0908901235', 'hoangquan@gmail.com', 'aa36f34db0838e60a6746e10c7559b5a47f5e72a553f0c5e3771973db9cdde88', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (27, 'ThiLan', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '1997-10-03', '0909012346', 'thilan@gmail.com', '21140fa108459bf2551d7ac5bb4438da9a479c7f18d33848a892432acb4985a9', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (28, 'PhongKien', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1999-09-13', '0900123457', 'phongkien@gmail.com', '77c0160d874d999cf0bc24c871da4912c6289db40884b7d96aea6875ef591bf4', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (29, 'QuyenBao', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '1994-03-20', '0901234569', 'quyenbao@gmail.com', '1bea69af293f709c99bd48a207a7c336c274bde9b2f735ef579112ef5d0d9932', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (30, 'MinhLe', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1993-06-25', '0902345680', 'minhle@gmail.com', '89af68fb55f6caac54c71235ce243e8433696bd6d8151a311533d0f2316399f5', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (31, 'AnhDuy', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1991-04-10', '0903456781', 'annduy@gmail.com', '7cd38f18c76fb37258ec6763bff74e05e1d763cf2ff592eecea6ce26005db3fd', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (32, 'ThaoChau', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '1996-12-07', '0904567892', 'thaochau@gmail.com', 'e04db10db35e994f542d837d791c686c89d631cd0b15a9b84c2fc7884953ac90', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (33, 'ThiLe', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '2000-05-14', '0905678903', 'thile@gmail.com', 'fc22afde115ab8e6c077e0d72dfae953ecd687e921185091e61e387899edeb36', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (34, 'HuyDung', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1994-01-16', '0906789014', 'huydung@gmail.com', '37a3888cf16d624800c5fa9b6c0494f6e7dc12fa480d8e7d94de53eaa7566e6e', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (35, 'TuanAnh', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1999-11-03', '0907890125', 'tuananh@gmail.com', '45ed646a13702d67b5adc8ddbfec8449e4278dbc06922fc52f6acc545e1f068b', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (36, 'NgocMai', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '1995-03-19', '0908901236', 'ngocmai@gmail.com', '48bb118c96c612952aef1cdb5ca01c95337937a22b63e469bafc752b1e15de9f', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (37, 'KienDong', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '2000-04-18', '0909012347', 'kiendong@gmail.com', '6e2c4d59b6ddc86a503750de96ea7eba538a28a9996576480927af9981557cb9', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (38, 'MyHien', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '1998-02-10', '0900123458', 'myhien@gmail.com', 'f399ed4026e7586b2010a9f0d030aa59a11c47d47ce4c713db8ff679df8733bd', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (39, 'HoangTam', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1997-09-05', '0901234570', 'hoangtam@gmail.com', '7b8cddfc7bd0197e88e4793bdfdd07bc3b705feadf352f6e70319bdb4425a1d7', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (40, 'KimLien', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '2002-08-11', '0902345681', 'kimlien@gmail.com', '608250e572b83441711800651b7a85a954ae0d9b10650c14c82b62eb5032f998', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (41, 'TuanHoang', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1993-05-16', '0903456782', 'tuanhoang@gmail.com', 'f283a0410bfdd8a4f5561bee7e736458d84a62470f141d5c88dca7dccf21a9c4', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (42, 'TamDuong', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '2000-01-01', '0904567893', 'tamduong@gmail.com', '424016f88453b79e35cc42e005eb4ceba067361c9193677375428b23ef47ed20', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (43, 'ThiBich', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '1992-11-25', '0905678904', 'thibich@gmail.com', '15660f1fd659c450295055e733e9d6b6d61d1bea20f2f4983bfd104d544012ca', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (44, 'AnhTuan', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1994-12-20', '0906789015', 'anhtuan@gmail.com', '39994ddf91c2348accc60b132bdc04ef199a9198e52392739b1c64782f2fe13f', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (45, 'ThiDuong', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '2001-09-08', '0907890126', 'thiduong@gmail.com', '6df976dccb4ddf9ef5bd198ccbe70ba5492c3e4d24496d1bf8927a25ffaa8f9a', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (46, 'HoangTan', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '1996-06-22', '0908901237', 'hoangtans@gmail.com', '974df4154e5902cd77f945bc0d27d0fb3f84c4bf7324d9a0862a2ee5f3b8b10d', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (47, 'NguyenThanh', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '2002-02-14', '0909012348', 'nguyenthanh@gmail.com', '617cb35fd8c3875701b7242e1b5ebc7a97bdd76881ea18704ffba5fe522c6398', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (48, 'ThiHa', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '1999-08-25', '0900123459', 'thiha@gmail.com', '1b7b803e56d4081faf32816228ecc5a02bbdbd39aea682cde4f808a8ae0b3f7b', 1, '2025-05-28 11:09:53', '2025-05-28 11:09:53', NULL);
INSERT INTO `users` VALUES (52, 'Nguyễn Hữu Thịnh', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'other', NULL, NULL, 'thinhnguyen23052004@gmail.com', '0cadf58f-0f0a-47b4-be2b-56d03eeb9ffa', 1, '2025-05-29 11:59:16', '2025-05-29 11:59:16', NULL);
INSERT INTO `users` VALUES (53, 'Nguyễn Thịnh', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'other', NULL, NULL, 'Nguyễn Thịnh@gmail.com', 'd466c402-436b-422f-a0db-e8d2b02e8d37', 1, '2025-05-29 12:01:06', '2025-05-29 12:01:06', NULL);
INSERT INTO `users` VALUES (57, 'thinh123', 'http://res.cloudinary.com/djhqmrh8s/image/upload/v1748836087/notswlmfvqd8j7ouarzw.png', 'male', '1996-05-28', '0958899001', 'shadow05.rx@gmail.com', '$2a$10$yYTeInF8Hoz.QU8O8TmTieIKxCfpWseL4tfOKR1dZRtF8lzwIYKcq', 0, '2025-06-02 10:46:57', '2026-06-13 06:46:56', NULL);
INSERT INTO `users` VALUES (58, 'diem', 'http://res.cloudinary.com/dwjztnzgv/image/upload/v1780993090/b2mmuajxt4jynahyuiul.jpg', 'female', '2000-01-01', '0999888777', 'ngocdiem3107@gmail.com', '$2a$10$yYTeInF8Hoz.QU8O8TmTieIKxCfpWseL4tfOKR1dZRtF8lzwIYKcq', 1, '2026-05-26 13:39:54', '2026-06-09 17:06:55', NULL);
INSERT INTO `users` VALUES (59, 'diem_admin', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'male', '2000-02-10', '0939534322', 'ngocdiem3107200@gmail.com', '$2a$10$yYTeInF8Hoz.QU8O8TmTieIKxCfpWseL4tfOKR1dZRtF8lzwIYKcq', 1, '2026-05-26 13:42:42', '2026-06-07 04:36:32', NULL);
INSERT INTO `users` VALUES (86, 'test', 'https://dulichnghialo.vn/wp-content/uploads/2024/10/avatar-fb-mac-dinh-46nlrTXx.jpg', 'female', '2002-01-05', '0363905912', 'blockuser747509@gmail.com', '$2a$10$yYTeInF8Hoz.QU8O8TmTieIKxCfpWseL4tfOKR1dZRtF8lzwIYKcq', 1, '2026-06-14 07:25:49', '2026-06-14 08:30:12', NULL);

-- ----------------------------
-- Table structure for password_reset_tokens
-- ----------------------------
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NULL DEFAULT current_timestamp(),
  `expires_at` datetime NOT NULL,
  `create_at` datetime(6) NULL DEFAULT NULL,
  `update_at` datetime(6) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_pw_token`(`token`) USING BTREE,
  INDEX `idx_email`(`email`) USING BTREE,
  CONSTRAINT `password_reset_tokens_ibfk_1` FOREIGN KEY (`email`) REFERENCES `users` (`email`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 36 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;



-- ----------------------------
-- Records of password_reset_tokens
-- ----------------------------
INSERT INTO `password_reset_tokens` VALUES (25, 'blockuser747509@gmail.com', '123456', '2026-06-14 07:25:55', '2026-06-14 07:27:55', NULL, NULL);

-- ----------------------------
-- Table structure for payments
-- ----------------------------
DROP TABLE IF EXISTS `payments`;
CREATE TABLE `payments`  (
  `payment_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `invoice_id` int(10) UNSIGNED NOT NULL,
  `amount` decimal(38, 2) NOT NULL,
  `payment_date` datetime NOT NULL,
  `payment_method` int(11) NOT NULL,
  `payment_status` enum('Pending','Completed','Failed','Refunded') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`payment_id`) USING BTREE,
  UNIQUE INDEX `invoice_id`(`invoice_id`) USING BTREE,
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`invoice_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 189 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of payments
-- ----------------------------
INSERT INTO `payments` VALUES (128, 238, 98461.00, '2026-05-30 14:34:31', 2, 'Completed');
INSERT INTO `payments` VALUES (129, 239, 129901.00, '2026-05-30 14:39:47', 2, 'Completed');
INSERT INTO `payments` VALUES (130, 240, 120501.00, '2026-05-30 14:43:30', 2, 'Completed');
INSERT INTO `payments` VALUES (131, 241, 230799.00, '2026-05-30 14:57:41', 1, 'Completed');
INSERT INTO `payments` VALUES (132, 242, 154652.00, '2026-05-30 14:58:06', 2, 'Completed');
INSERT INTO `payments` VALUES (133, 243, 98461.00, '2026-05-30 15:08:03', 2, 'Completed');
INSERT INTO `payments` VALUES (134, 244, 98461.00, '2026-05-30 15:26:21', 2, 'Completed');
INSERT INTO `payments` VALUES (135, 245, 100001.00, '2026-05-30 15:29:03', 2, 'Completed');
INSERT INTO `payments` VALUES (136, 246, 100001.00, '2026-05-30 15:31:32', 2, 'Refunded');
INSERT INTO `payments` VALUES (137, 247, 100001.00, '2026-05-30 15:43:06', 2, 'Refunded');
INSERT INTO `payments` VALUES (138, 248, 100001.00, '2026-05-30 15:50:52', 2, 'Completed');
INSERT INTO `payments` VALUES (139, 249, 100001.00, '2026-05-30 15:58:33', 2, 'Completed');
INSERT INTO `payments` VALUES (140, 250, 100001.00, '2026-05-30 16:01:41', 1, 'Completed');
INSERT INTO `payments` VALUES (141, 251, 100001.00, '2026-05-30 16:02:33', 2, 'Completed');
INSERT INTO `payments` VALUES (142, 252, 100001.00, '2026-05-30 16:17:37', 1, 'Completed');
INSERT INTO `payments` VALUES (143, 253, 100001.00, '2026-05-30 16:18:47', 2, 'Completed');
INSERT INTO `payments` VALUES (144, 254, 211999.00, '2026-05-31 19:38:09', 1, 'Completed');
INSERT INTO `payments` VALUES (145, 255, 211999.00, '2026-05-31 19:41:19', 1, 'Completed');
INSERT INTO `payments` VALUES (146, 256, 361399.00, '2026-06-01 09:37:02', 1, 'Completed');
INSERT INTO `payments` VALUES (147, 257, 179001.00, '2026-06-01 10:24:15', 1, 'Completed');
INSERT INTO `payments` VALUES (148, 258, 179001.00, '2026-06-01 10:32:29', 1, 'Completed');
INSERT INTO `payments` VALUES (149, 259, 179001.00, '2026-06-01 10:34:33', 1, 'Completed');
INSERT INTO `payments` VALUES (150, 260, 179001.00, '2026-06-01 10:36:14', 1, 'Completed');
INSERT INTO `payments` VALUES (151, 261, 179001.00, '2026-06-01 10:45:06', 1, 'Completed');
INSERT INTO `payments` VALUES (152, 262, 179001.00, '2026-06-01 10:56:03', 1, 'Completed');
INSERT INTO `payments` VALUES (153, 263, 179001.00, '2026-06-01 10:58:25', 1, 'Completed');
INSERT INTO `payments` VALUES (154, 264, 179001.00, '2026-06-01 10:59:11', 1, 'Completed');
INSERT INTO `payments` VALUES (155, 265, 179001.00, '2026-06-01 11:02:04', 1, 'Completed');
INSERT INTO `payments` VALUES (156, 266, 100001.00, '2026-06-01 11:05:27', 2, 'Completed');
INSERT INTO `payments` VALUES (157, 267, 95500.00, '2026-06-02 07:07:28', 1, 'Completed');
INSERT INTO `payments` VALUES (158, 268, 95500.00, '2026-06-02 07:08:23', 2, 'Pending');
INSERT INTO `payments` VALUES (159, 269, 174500.00, '2026-06-02 07:11:07', 1, 'Refunded');
INSERT INTO `payments` VALUES (160, 270, 95500.00, '2026-06-09 17:13:00', 1, 'Failed');
INSERT INTO `payments` VALUES (161, 271, 95500.00, '2026-06-09 17:13:55', 2, 'Failed');
INSERT INTO `payments` VALUES (162, 272, 174500.00, '2026-06-09 17:16:44', 1, 'Failed');
INSERT INTO `payments` VALUES (163, 273, 95500.00, '2026-06-11 06:52:47', 1, 'Failed');
INSERT INTO `payments` VALUES (164, 274, 95500.00, '2026-06-11 06:53:58', 2, 'Failed');
INSERT INTO `payments` VALUES (165, 275, 174500.00, '2026-06-11 16:03:42', 1, 'Failed');
INSERT INTO `payments` VALUES (166, 276, 174500.00, '2026-06-11 16:13:53', 1, 'Failed');
INSERT INTO `payments` VALUES (167, 277, 95500.00, '2026-06-11 16:24:39', 1, 'Completed');
INSERT INTO `payments` VALUES (168, 278, 95500.00, '2026-06-11 17:10:53', 1, 'Failed');
INSERT INTO `payments` VALUES (169, 279, 95500.00, '2026-06-11 17:26:39', 1, 'Completed');
INSERT INTO `payments` VALUES (170, 280, 95500.00, '2026-06-11 17:36:12', 1, 'Completed');
INSERT INTO `payments` VALUES (171, 281, 174500.00, '2026-06-11 17:40:19', 1, 'Failed');
INSERT INTO `payments` VALUES (172, 282, 174500.00, '2026-06-11 17:42:02', 1, 'Failed');
INSERT INTO `payments` VALUES (173, 283, 174500.00, '2026-06-11 17:44:33', 1, 'Failed');
INSERT INTO `payments` VALUES (174, 284, 174500.00, '2026-06-12 09:28:34', 1, 'Failed');
INSERT INTO `payments` VALUES (175, 285, 174500.00, '2026-06-12 09:30:07', 1, 'Failed');
INSERT INTO `payments` VALUES (176, 286, 174500.00, '2026-06-12 09:35:50', 1, 'Completed');
INSERT INTO `payments` VALUES (177, 287, 174500.00, '2026-06-13 10:41:53', 1, 'Failed');
INSERT INTO `payments` VALUES (178, 288, 95500.00, '2026-06-13 11:01:45', 1, 'Pending');
INSERT INTO `payments` VALUES (179, 289, 95500.00, '2026-06-13 11:02:27', 2, 'Completed');
INSERT INTO `payments` VALUES (180, 290, 95500.00, '2026-06-14 08:13:39', 1, 'Pending');
INSERT INTO `payments` VALUES (181, 291, 95500.00, '2026-06-14 08:14:52', 2, 'Refunded');
INSERT INTO `payments` VALUES (182, 292, 174500.00, '2026-06-14 08:17:35', 1, 'Failed');
INSERT INTO `payments` VALUES (183, 293, 95500.00, '2026-06-14 08:43:18', 1, 'Pending');
INSERT INTO `payments` VALUES (184, 294, 95500.00, '2026-06-14 08:44:31', 2, 'Refunded');
INSERT INTO `payments` VALUES (185, 295, 174500.00, '2026-06-14 08:47:16', 1, 'Failed');
INSERT INTO `payments` VALUES (186, 296, 95500.00, '2026-06-14 09:08:11', 1, 'Pending');
INSERT INTO `payments` VALUES (187, 297, 95500.00, '2026-06-14 09:09:02', 2, 'Refunded');
INSERT INTO `payments` VALUES (188, 298, 174500.00, '2026-06-14 09:11:39', 1, 'Failed');

-- ----------------------------
-- Table structure for promotions
-- ----------------------------
DROP TABLE IF EXISTS `promotions`;
CREATE TABLE `promotions`  (
  `promotion_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `promotion_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount` double NOT NULL,
  `start_date` datetime NULL DEFAULT NULL,
  `end_date` datetime NULL DEFAULT NULL,
  `is_active` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`promotion_id`) USING BTREE,
  UNIQUE INDEX `promotion_name`(`promotion_name`) USING BTREE,
  CONSTRAINT `chk_dates` CHECK (`start_date` <= `end_date`)
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of promotions
-- ----------------------------
INSERT INTO `promotions` VALUES (1, 'Khuyến mãi 5%', 0.05, '2025-01-16 00:00:00', '2027-01-31 23:59:59', 1);
INSERT INTO `promotions` VALUES (2, 'Khuyến mãi 10%', 0.1, '2025-01-16 00:00:00', '2027-01-31 23:59:59', 1);
INSERT INTO `promotions` VALUES (3, 'Khuyến mãi 15%', 0.15, '2025-01-16 00:00:00', '2027-01-31 23:59:59', 1);
INSERT INTO `promotions` VALUES (4, 'Khuyến mãi 20%', 0.2, '2025-01-16 00:00:00', '2027-01-31 23:59:59', 1);
INSERT INTO `promotions` VALUES (5, 'Khuyến mãi 50%', 0.5, '2024-01-16 00:00:00', '2027-01-31 23:59:59', 0);

-- ----------------------------
-- Table structure for publishers
-- ----------------------------
DROP TABLE IF EXISTS `publishers`;
CREATE TABLE `publishers`  (
  `p_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `p_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `p_address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `p_phone` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`p_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of publishers
-- ----------------------------
INSERT INTO `publishers` VALUES (1, 'NXB Lao Động', '85 Cách Mạng Tháng Tám, Phường Phạm Ngũ Lão, Quận 1, Thành phố Hồ Chí Minh', '028 3839 0970');
INSERT INTO `publishers` VALUES (2, 'NXB Trẻ', '161B Lý Chính Thắng, Phường Võ Thị Sáu, Quận 3, TP. Hồ Chí Minh', '028 3931 6289');
INSERT INTO `publishers` VALUES (3, 'NXB giáo dục Việt Nam', 'Số 81 Trần Hưng Đạo, Hoàn Kiếm, Hà Nội', '024 3822 0801');
INSERT INTO `publishers` VALUES (4, 'NXB Kim Đồng', '55 Quang Trung, Hai Bà Trưng, Hà Nội', '1900571595');
INSERT INTO `publishers` VALUES (5, 'NXB Hội Nhà văn', 'Số 65 Nguyễn Du, Hà Nội', '024 3822 2135');
INSERT INTO `publishers` VALUES (6, 'NXB Phương Nam', '231 Đ. Nguyễn Văn Cừ, Phường 4, Quận 5, Hồ Chí Minh', '028 7303 5556');
INSERT INTO `publishers` VALUES (7, 'NXB Thế Giới', '7 Đ. Nguyễn Thị Minh Khai, Bến Nghé, Quận 1, Hồ Chí Minh', '028 3822 0102');
INSERT INTO `publishers` VALUES (8, 'NXB Phụ Nữ', '39 P. Hàng Chuối, Phạm Đình Hổ, Hai Bà Trưng, Hà Nội', '024 3971 0717');
INSERT INTO `publishers` VALUES (9, 'NXB Dân Trí', 'Số 278, Tôn Đức Thắng, Đống Đa, Hà Nội', '024 6686 0751');
INSERT INTO `publishers` VALUES (10, 'NXB Khoa Học - Xã Hội', '26 Lý Thường Kiệt, Phường Hàng Bài, Quận Hoàn Kiếm, Hà Nội', '(84) 39719073');
INSERT INTO `publishers` VALUES (11, 'NXB Tổng Hợp TP. HCM', 'QMJX+3MP, Bến Nghé, Quận 1, Hồ Chí Minh', '028 3823 8191');
INSERT INTO `publishers` VALUES (12, 'NXB Thanh Niên', '143 Pasteur, Phường 6, Quận 3, Hồ Chí Minh', '028 3910 6963');
INSERT INTO `publishers` VALUES (13, 'NXB Công Thương', 'Tòa nhà Bộ Công Thương, 655 Đ. Phạm Văn Đồng, phường, Bắc Từ Liêm, Hà Nội', '024 3938 7165');
INSERT INTO `publishers` VALUES (14, 'NXB Hà Nội', '4 P. Tống Duy Tân, Hàng Bông, Hoàn Kiếm, Hà Nội', '024 3825 2916');
INSERT INTO `publishers` VALUES (15, 'NXB Văn Học', '290/20 Đ. Nam Kỳ Khởi Nghĩa, Phường 8, Quận 3, Hồ Chí Minh', '028 3526 5845');
INSERT INTO `publishers` VALUES (16, 'Đang cập nhật', '', '');
INSERT INTO `publishers` VALUES (17, 'aaaaaa', '111111', '0111111111');

-- ----------------------------
-- Table structure for resource
-- ----------------------------
DROP TABLE IF EXISTS `resource`;
CREATE TABLE `resource`  (
  `resource_id` int(11) NOT NULL AUTO_INCREMENT,
  `resource_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `resource_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  `create_at` datetime(6) NULL DEFAULT NULL,
  `update_at` datetime(6) NULL DEFAULT NULL,
  PRIMARY KEY (`resource_id`) USING BTREE,
  UNIQUE INDEX `resource_code`(`resource_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of resource
-- ----------------------------
INSERT INTO `resource` VALUES (1, 'USER_MGMT', 'Quản lý người dùng', 'Chức năng quản lý thông tin người dùng, bao gồm thêm, sửa, xóa người dùng', '2025-05-28 11:08:59', '2025-05-28 11:08:59', NULL, NULL);
INSERT INTO `resource` VALUES (2, 'PRODUCT_MGMT', 'Quản lý sản phẩm', 'Chức năng quản lý sản phẩm, bao gồm thêm, sửa, xóa sản phẩm', '2025-05-28 11:08:59', '2025-05-28 11:08:59', NULL, NULL);
INSERT INTO `resource` VALUES (3, 'ORDER_MGMT', 'Quản lý đơn hàng', 'Chức năng quản lý đơn hàng, bao gồm xem, cập nhật trạng thái đơn hàng', '2025-05-28 11:08:59', '2025-05-28 11:08:59', NULL, NULL);
INSERT INTO `resource` VALUES (4, 'CATEGORY_MGMT', 'Quản lý danh mục', 'Chức năng quản lý danh mục sản phẩm', '2025-05-28 11:08:59', '2025-05-28 11:08:59', NULL, NULL);
INSERT INTO `resource` VALUES (5, 'STOCK_MGMT', 'Quản lý kho', 'Chức năng quản lí kho', '2025-06-02 09:43:29', '2025-06-02 09:43:29', NULL, NULL);
INSERT INTO `resource` VALUES (6, 'PROMOTION_MGMT', 'Quản lý khuyễn mãi', 'Chức năng quản lí khuyến mãi', '2025-06-02 10:41:44', '2025-06-02 10:41:44', NULL, NULL);
INSERT INTO `resource` VALUES (7, 'PUBLISHER_MGMT', 'Quản lý nhà sản xuất', 'Chức năng quản lí nhà sản xuất', '2025-06-02 10:42:56', '2025-06-02 10:42:56', NULL, NULL);
INSERT INTO `resource` VALUES (8, 'ROLE_MGMT', 'Quản lý vai trò', 'Chức năng quản lí vai trò', '2025-06-02 11:04:16', '2025-06-02 11:04:16', NULL, NULL);

-- ----------------------------
-- Table structure for reviews
-- ----------------------------
DROP TABLE IF EXISTS `reviews`;
CREATE TABLE `reviews`  (
  `review_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `invoice_id` int(10) UNSIGNED NOT NULL,
  `b_id` int(10) UNSIGNED NOT NULL,
  `uid` int(10) UNSIGNED NOT NULL,
  `review_date` datetime NOT NULL,
  `rating` int(11) NULL DEFAULT NULL,
  `comment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`review_id`) USING BTREE,
  UNIQUE INDEX `unq_invoice_book`(`invoice_id`, `b_id`) USING BTREE,
  INDEX `b_id`(`b_id`) USING BTREE,
  INDEX `uid`(`uid`) USING BTREE,
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`invoice_id`, `b_id`) REFERENCES `invoice_details` (`invoice_id`, `b_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`b_id`) REFERENCES `books` (`b_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`uid`) REFERENCES `users` (`uid`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of reviews
-- ----------------------------
INSERT INTO `reviews` VALUES (1, 260, 1, 58, '2026-06-01 10:57:22', 4, 'Tốt');
INSERT INTO `reviews` VALUES (2, 266, 1, 58, '2026-06-09 17:40:15', 4, 'Hay');
INSERT INTO `reviews` VALUES (3, 280, 1, 58, '2026-06-11 17:36:32', 5, 'Sản phẩm đóng gói rất cẩn thận, sách chất lượng tốt, giao hàng cực nhanh!');

-- ----------------------------
-- Table structure for role_resource
-- ----------------------------
DROP TABLE IF EXISTS `role_resource`;
CREATE TABLE `role_resource`  (
  `role_id` int(10) UNSIGNED NOT NULL,
  `resource_id` int(11) NOT NULL,
  `permission` int(11) NOT NULL DEFAULT 1 COMMENT '1: Read, 2: Write, 3: Delete',
  PRIMARY KEY (`role_id`, `resource_id`) USING BTREE,
  INDEX `resource_id`(`resource_id`) USING BTREE,
  CONSTRAINT `role_resource_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `role_resource_ibfk_2` FOREIGN KEY (`resource_id`) REFERENCES `resource` (`resource_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of role_resource
-- ----------------------------
INSERT INTO `role_resource` VALUES (1, 1, 7);
INSERT INTO `role_resource` VALUES (1, 2, 7);
INSERT INTO `role_resource` VALUES (1, 3, 7);
INSERT INTO `role_resource` VALUES (1, 4, 7);
INSERT INTO `role_resource` VALUES (1, 5, 7);
INSERT INTO `role_resource` VALUES (1, 6, 7);
INSERT INTO `role_resource` VALUES (1, 7, 7);
INSERT INTO `role_resource` VALUES (1, 8, 7);
INSERT INTO `role_resource` VALUES (2, 1, 4);
INSERT INTO `role_resource` VALUES (2, 2, 4);
INSERT INTO `role_resource` VALUES (2, 3, 7);
INSERT INTO `role_resource` VALUES (3, 2, 7);
INSERT INTO `role_resource` VALUES (3, 4, 7);
INSERT INTO `role_resource` VALUES (3, 5, 7);
INSERT INTO `role_resource` VALUES (3, 7, 7);

-- ----------------------------
-- Table structure for roles
-- ----------------------------
DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles`  (
  `role_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `role_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`role_id`) USING BTREE,
  UNIQUE INDEX `role_name`(`role_name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of roles
-- ----------------------------
INSERT INTO `roles` VALUES (1, 'ADMIN', 'Quản trị viên toàn quyền hệ thống');
INSERT INTO `roles` VALUES (2, 'ORDER_STAFF', 'Nhân viên xử lý đơn hàng');
INSERT INTO `roles` VALUES (3, 'STOCK_MANAGER', 'Quản lý kho hàng');
INSERT INTO `roles` VALUES (4, 'CUSTOMER', 'Khách hàng');

-- ----------------------------
-- Table structure for stocks
-- ----------------------------
DROP TABLE IF EXISTS `stocks`;
CREATE TABLE `stocks`  (
  `stock_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `b_id` int(10) UNSIGNED NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `stock_date` datetime NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`stock_id`) USING BTREE,
  INDEX `idx_stock_query`(`b_id`, `quantity`, `stock_date`) USING BTREE,
  CONSTRAINT `stocks_ibfk_1` FOREIGN KEY (`b_id`) REFERENCES `books` (`b_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 71 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of stocks
-- ----------------------------
INSERT INTO `stocks` VALUES (10, 1, 10, '2025-04-05 12:00:00');
INSERT INTO `stocks` VALUES (4, 1, 20, '2025-01-05 14:00:00');
INSERT INTO `stocks` VALUES (1, 1, 50, '2024-12-01 10:00:00');
INSERT INTO `stocks` VALUES (6, 2, 25, '2025-02-12 16:10:00');
INSERT INTO `stocks` VALUES (2, 2, 30, '2024-12-02 11:30:00');
INSERT INTO `stocks` VALUES (8, 3, 15, '2025-03-15 17:00:00');
INSERT INTO `stocks` VALUES (3, 3, 40, '2024-12-03 09:45:00');
INSERT INTO `stocks` VALUES (5, 4, 60, '2025-01-10 08:20:00');
INSERT INTO `stocks` VALUES (7, 5, 100, '2025-03-01 13:00:00');
INSERT INTO `stocks` VALUES (9, 6, 80, '2025-04-01 10:30:00');
INSERT INTO `stocks` VALUES (11, 7, 30, '2025-03-01 09:00:00');
INSERT INTO `stocks` VALUES (12, 8, 40, '2025-03-02 09:10:00');
INSERT INTO `stocks` VALUES (13, 9, 25, '2025-03-03 09:20:00');
INSERT INTO `stocks` VALUES (14, 10, 35, '2025-03-04 09:30:00');
INSERT INTO `stocks` VALUES (16, 12, 20, '2025-03-06 09:50:00');
INSERT INTO `stocks` VALUES (17, 13, 60, '2025-03-07 10:00:00');
INSERT INTO `stocks` VALUES (18, 14, 45, '2025-03-08 10:10:00');
INSERT INTO `stocks` VALUES (19, 15, 55, '2025-03-09 10:20:00');
INSERT INTO `stocks` VALUES (20, 16, 30, '2025-03-10 10:30:00');
INSERT INTO `stocks` VALUES (21, 17, 40, '2025-03-11 10:40:00');
INSERT INTO `stocks` VALUES (22, 18, 35, '2025-03-12 10:50:00');
INSERT INTO `stocks` VALUES (23, 19, 25, '2025-03-13 11:00:00');
INSERT INTO `stocks` VALUES (24, 20, 50, '2025-03-14 11:10:00');
INSERT INTO `stocks` VALUES (25, 21, 45, '2025-03-15 11:20:00');
INSERT INTO `stocks` VALUES (26, 22, 60, '2025-03-16 11:30:00');
INSERT INTO `stocks` VALUES (27, 23, 30, '2025-03-17 11:40:00');
INSERT INTO `stocks` VALUES (28, 24, 20, '2025-03-18 11:50:00');
INSERT INTO `stocks` VALUES (29, 25, 55, '2025-03-19 12:00:00');
INSERT INTO `stocks` VALUES (30, 26, 35, '2025-03-20 12:10:00');
INSERT INTO `stocks` VALUES (31, 27, 40, '2025-03-21 12:20:00');
INSERT INTO `stocks` VALUES (32, 28, 45, '2025-03-22 12:30:00');
INSERT INTO `stocks` VALUES (33, 29, 50, '2025-03-23 12:40:00');
INSERT INTO `stocks` VALUES (34, 30, 30, '2025-03-24 12:50:00');
INSERT INTO `stocks` VALUES (35, 31, 25, '2025-03-25 13:00:00');
INSERT INTO `stocks` VALUES (36, 32, 60, '2025-03-26 13:10:00');
INSERT INTO `stocks` VALUES (37, 33, 55, '2025-03-27 13:20:00');
INSERT INTO `stocks` VALUES (38, 34, 35, '2025-03-28 13:30:00');
INSERT INTO `stocks` VALUES (39, 35, 40, '2025-03-29 13:40:00');
INSERT INTO `stocks` VALUES (40, 36, 45, '2025-03-30 13:50:00');
INSERT INTO `stocks` VALUES (41, 37, 50, '2025-03-31 14:00:00');
INSERT INTO `stocks` VALUES (42, 38, 60, '2025-04-01 14:10:00');
INSERT INTO `stocks` VALUES (43, 39, 20, '2025-04-02 14:20:00');
INSERT INTO `stocks` VALUES (44, 40, 30, '2025-04-03 14:30:00');
INSERT INTO `stocks` VALUES (45, 41, 25, '2025-04-04 14:40:00');
INSERT INTO `stocks` VALUES (46, 42, 35, '2025-04-05 14:50:00');
INSERT INTO `stocks` VALUES (47, 43, 40, '2025-04-06 15:00:00');
INSERT INTO `stocks` VALUES (48, 44, 45, '2025-04-07 15:10:00');
INSERT INTO `stocks` VALUES (49, 45, 50, '2025-04-08 15:20:00');
INSERT INTO `stocks` VALUES (50, 46, 55, '2025-04-09 15:30:00');
INSERT INTO `stocks` VALUES (51, 47, 60, '2025-04-10 15:40:00');
INSERT INTO `stocks` VALUES (52, 48, 35, '2025-04-11 15:50:00');
INSERT INTO `stocks` VALUES (53, 49, 30, '2025-04-12 16:00:00');
INSERT INTO `stocks` VALUES (54, 50, 25, '2025-04-13 16:10:00');
INSERT INTO `stocks` VALUES (55, 51, 40, '2025-04-14 16:20:00');
INSERT INTO `stocks` VALUES (56, 52, 50, '2025-04-15 16:30:00');
INSERT INTO `stocks` VALUES (57, 53, 55, '2025-04-16 16:40:00');
INSERT INTO `stocks` VALUES (58, 54, 60, '2025-04-17 16:50:00');
INSERT INTO `stocks` VALUES (59, 55, 20, '2025-04-18 17:00:00');
INSERT INTO `stocks` VALUES (60, 56, 35, '2025-04-19 17:10:00');
INSERT INTO `stocks` VALUES (61, 57, 30, '2025-04-20 17:20:00');
INSERT INTO `stocks` VALUES (62, 58, 25, '2025-04-21 17:30:00');
INSERT INTO `stocks` VALUES (63, 59, 40, '2025-04-22 17:40:00');
INSERT INTO `stocks` VALUES (64, 60, 45, '2025-04-23 17:50:00');
INSERT INTO `stocks` VALUES (65, 61, 50, '2025-04-24 18:00:00');
INSERT INTO `stocks` VALUES (66, 62, 55, '2025-04-25 18:10:00');
INSERT INTO `stocks` VALUES (67, 63, 60, '2025-04-26 18:20:00');
INSERT INTO `stocks` VALUES (68, 64, 35, '2025-04-27 18:30:00');
INSERT INTO `stocks` VALUES (69, 65, 30, '2025-04-28 18:40:00');
INSERT INTO `stocks` VALUES (70, 66, 25, '2025-04-29 18:50:00');

-- ----------------------------
-- Table structure for user_roles
-- ----------------------------
DROP TABLE IF EXISTS `user_roles`;
CREATE TABLE `user_roles`  (
  `uid` int(10) UNSIGNED NOT NULL,
  `role_id` int(10) UNSIGNED NOT NULL,
  PRIMARY KEY (`uid`, `role_id`) USING BTREE,
  INDEX `role_id`(`role_id`) USING BTREE,
  CONSTRAINT `user_roles_ibfk_1` FOREIGN KEY (`uid`) REFERENCES `users` (`uid`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `user_roles_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_roles
-- ----------------------------
INSERT INTO `user_roles` VALUES (58, 4);
INSERT INTO `user_roles` VALUES (59, 1);
INSERT INTO `user_roles` VALUES (86, 4);

-- ----------------------------
-- Table structure for wish_lists
-- ----------------------------
DROP TABLE IF EXISTS `wish_lists`;
CREATE TABLE `wish_lists`  (
  `wid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `uid` int(10) UNSIGNED NOT NULL,
  `create_at` datetime NULL DEFAULT current_timestamp(),
  `update_at` datetime NULL DEFAULT current_timestamp() ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`wid`) USING BTREE,
  UNIQUE INDEX `uid`(`uid`) USING BTREE,
  CONSTRAINT `wish_lists_ibfk_1` FOREIGN KEY (`uid`) REFERENCES `users` (`uid`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wish_lists
-- ----------------------------

-- ----------------------------
-- Table structure for wishlist_details
-- ----------------------------
DROP TABLE IF EXISTS `wishlist_details`;
CREATE TABLE `wishlist_details`  (
  `wid` int(10) UNSIGNED NOT NULL,
  `b_id` int(10) UNSIGNED NOT NULL,
  `added_date` datetime NOT NULL,
  PRIMARY KEY (`wid`, `b_id`) USING BTREE,
  INDEX `b_id`(`b_id`) USING BTREE,
  CONSTRAINT `wishlist_details_ibfk_1` FOREIGN KEY (`wid`) REFERENCES `wish_lists` (`wid`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `wishlist_details_ibfk_2` FOREIGN KEY (`b_id`) REFERENCES `books` (`b_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wishlist_details
-- ----------------------------

-- ----------------------------
-- Triggers structure for table invoice_details
-- ----------------------------
DROP TRIGGER IF EXISTS `after_invoice_detail_insert`;
delimiter ;;
CREATE TRIGGER `after_invoice_detail_insert` AFTER INSERT ON `invoice_details` FOR EACH ROW BEGIN
    IF (SELECT stock_quantity FROM books WHERE b_id = NEW.b_id) < NEW.quantity THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Not enough stock for this book';
    END IF;
    UPDATE books 
    SET stock_quantity = stock_quantity - NEW.quantity,
        sold_quantity = sold_quantity + NEW.quantity 
    WHERE b_id = NEW.b_id;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table invoice_details
-- ----------------------------
DROP TRIGGER IF EXISTS `after_invoice_detail_delete`;
delimiter ;;
CREATE TRIGGER `after_invoice_detail_delete` AFTER DELETE ON `invoice_details` FOR EACH ROW BEGIN
    UPDATE books 
    SET stock_quantity = stock_quantity + OLD.quantity,
        sold_quantity = sold_quantity - OLD.quantity 
    WHERE b_id = OLD.b_id;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table reviews
-- ----------------------------
DROP TRIGGER IF EXISTS `before_review_insert`;
delimiter ;;
CREATE TRIGGER `before_review_insert` BEFORE INSERT ON `reviews` FOR EACH ROW BEGIN
    DECLARE v_status VARCHAR(20);
    DECLARE v_uid INT;

    SELECT status, uid INTO v_status, v_uid FROM invoices WHERE invoice_id = NEW.invoice_id;

    IF v_status != 'Completed' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Only completed orders can be reviewed';
    END IF;

    IF v_uid != NEW.uid THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can only review your own orders';
    END IF;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table stocks
-- ----------------------------
DROP TRIGGER IF EXISTS `after_stock_insert`;
delimiter ;;
CREATE TRIGGER `after_stock_insert` AFTER INSERT ON `stocks` FOR EACH ROW BEGIN
    UPDATE books SET stock_quantity = stock_quantity + NEW.quantity WHERE b_id = NEW.b_id;
END
;;
delimiter ;

SET FOREIGN_KEY_CHECKS = 1;
