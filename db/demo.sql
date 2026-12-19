
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(60) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (5,'Выпечка'),(6,'Десерты'),(1,'Завтраки'),(4,'Основные блюда'),(2,'Салаты'),(3,'Супы');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `collection_recipes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `collection_recipes` (
  `collectionId` int(11) NOT NULL,
  `recipeId` int(11) NOT NULL,
  PRIMARY KEY (`collectionId`,`recipeId`),
  KEY `recipeId` (`recipeId`),
  CONSTRAINT `collection_recipes_ibfk_1` FOREIGN KEY (`collectionId`) REFERENCES `collections` (`id`) ON DELETE CASCADE,
  CONSTRAINT `collection_recipes_ibfk_2` FOREIGN KEY (`recipeId`) REFERENCES `recipes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `collection_recipes` WRITE;
/*!40000 ALTER TABLE `collection_recipes` DISABLE KEYS */;
/*!40000 ALTER TABLE `collection_recipes` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `collections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `collections` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userId` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `userId` (`userId`,`name`),
  CONSTRAINT `collections_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `collections` WRITE;
/*!40000 ALTER TABLE `collections` DISABLE KEYS */;
INSERT INTO `collections` VALUES (1,1,'Избранное'),(2,2,'Избранное'),(3,3,'Избранное'),(4,4,'Избранное'),(5,5,'Избранное'),(6,6,'Избранное');
/*!40000 ALTER TABLE `collections` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ingredient_units`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ingredient_units` (
  `ingredientId` int(11) NOT NULL,
  `unitId` int(11) NOT NULL,
  PRIMARY KEY (`ingredientId`,`unitId`),
  KEY `unitId` (`unitId`),
  CONSTRAINT `ingredient_units_ibfk_1` FOREIGN KEY (`ingredientId`) REFERENCES `ingredients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ingredient_units_ibfk_2` FOREIGN KEY (`unitId`) REFERENCES `units` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ingredient_units` WRITE;
/*!40000 ALTER TABLE `ingredient_units` DISABLE KEYS */;
INSERT INTO `ingredient_units` VALUES (1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),(8,1),(8,5),(9,3),(10,1),(11,9),(12,5),(13,1),(14,5),(15,5),(16,1),(17,1),(18,1),(19,1),(20,1),(21,3),(22,1),(23,1),(24,1),(25,1),(26,1),(27,1),(28,1),(29,3),(30,1),(31,1),(32,1),(33,1),(34,1),(35,3),(36,1),(37,1),(38,1),(39,1),(40,1);
/*!40000 ALTER TABLE `ingredient_units` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ingredients` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ingredients` WRITE;
/*!40000 ALTER TABLE `ingredients` DISABLE KEYS */;
INSERT INTO `ingredients` VALUES (12,'Авокадо'),(5,'Базилик'),(38,'Бекон'),(29,'Бульон'),(31,'Ванильный сахар'),(21,'Вода'),(25,'Горчица'),(37,'Грибы'),(20,'Желатин'),(28,'Имбирь'),(15,'Лимон'),(23,'Лосось'),(8,'Лук'),(34,'Маслины'),(10,'Масло сливочное'),(24,'Мёд'),(27,'Морковь'),(3,'Моцарелла'),(30,'Мука'),(33,'Огурцы'),(35,'Оливковое масло'),(4,'Пармезан'),(16,'Печенье'),(6,'Рис'),(19,'Сахар'),(9,'Сливки'),(18,'Сметана'),(36,'Спагетти'),(26,'Спаржа'),(17,'Творог'),(39,'Творожный сыр'),(1,'Тесто для пиццы'),(2,'Томаты'),(40,'Тыква'),(13,'Фета'),(11,'Хлеб'),(32,'Черника'),(7,'Шампиньоны'),(22,'Ягоды'),(14,'Яйцо');
/*!40000 ALTER TABLE `ingredients` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `recipe_ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `recipe_ingredients` (
  `recipeId` int(11) NOT NULL,
  `ingredientId` int(11) NOT NULL,
  `unitId` int(11) NOT NULL,
  `quantity` decimal(12,3) NOT NULL CHECK (`quantity` > 0),
  PRIMARY KEY (`recipeId`,`ingredientId`),
  KEY `unitId` (`unitId`),
  KEY `ingredientId` (`ingredientId`,`unitId`),
  CONSTRAINT `recipe_ingredients_ibfk_1` FOREIGN KEY (`recipeId`) REFERENCES `recipes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `recipe_ingredients_ibfk_2` FOREIGN KEY (`ingredientId`) REFERENCES `ingredients` (`id`),
  CONSTRAINT `recipe_ingredients_ibfk_3` FOREIGN KEY (`unitId`) REFERENCES `units` (`id`),
  CONSTRAINT `recipe_ingredients_ibfk_4` FOREIGN KEY (`ingredientId`, `unitId`) REFERENCES `ingredient_units` (`ingredientId`, `unitId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `recipe_ingredients` WRITE;
/*!40000 ALTER TABLE `recipe_ingredients` DISABLE KEYS */;
INSERT INTO `recipe_ingredients` VALUES (1,1,1,400.000),(1,2,1,250.000),(1,3,1,140.000),(1,4,1,60.000),(1,5,1,10.000),(2,6,1,210.000),(2,7,1,250.000),(2,8,1,70.000),(2,9,3,120.000),(2,10,1,20.000),(3,11,9,2.000),(3,12,5,1.000),(3,13,1,60.000),(3,14,5,2.000),(3,15,5,0.250),(4,10,1,80.000),(4,16,1,180.000),(4,17,1,450.000),(4,18,1,180.000),(4,19,1,80.000),(4,20,1,15.000),(4,21,3,80.000),(4,22,1,150.000),(5,15,5,0.500),(5,23,1,360.000),(5,24,1,20.000),(5,25,1,15.000),(5,26,1,200.000),(6,8,1,80.000),(6,9,3,100.000),(6,27,1,600.000),(6,28,1,10.000),(6,29,3,750.000),(7,10,1,15.000),(7,14,5,1.000),(7,17,1,300.000),(7,30,1,45.000),(7,31,1,10.000),(7,32,1,90.000),(8,2,1,300.000),(8,8,1,30.000),(8,13,1,120.000),(8,33,1,200.000),(8,34,1,60.000),(8,35,3,25.000),(9,4,1,25.000),(9,9,3,100.000),(9,36,1,180.000),(9,37,1,150.000),(9,38,1,70.000),(10,1,1,400.000),(10,2,1,200.000),(10,3,1,180.000),(10,5,1,10.000),(11,4,1,40.000),(11,6,1,160.000),(11,29,3,600.000),(11,37,1,200.000),(12,11,9,1.000),(12,12,5,0.500),(12,14,5,1.000),(13,10,1,80.000),(13,14,5,3.000),(13,16,1,200.000),(13,19,1,120.000),(13,32,1,150.000),(13,39,1,500.000),(14,15,5,1.000),(14,23,1,350.000),(14,26,1,200.000),(14,35,3,15.000),(15,8,5,1.000),(15,9,3,150.000),(15,29,3,500.000),(15,40,1,700.000),(16,14,5,1.000),(16,17,1,400.000),(16,18,1,80.000),(16,22,1,120.000),(16,30,1,60.000),(17,2,1,200.000),(17,12,5,1.000),(17,13,1,80.000),(17,33,1,150.000),(17,35,3,20.000),(18,4,1,50.000),(18,14,5,2.000),(18,36,1,200.000),(18,38,1,100.000);
/*!40000 ALTER TABLE `recipe_ingredients` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `recipes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `recipes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `authorId` int(11) NOT NULL,
  `categoryId` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `minutes` int(11) NOT NULL CHECK (`minutes` > 0),
  `servings` int(11) NOT NULL CHECK (`servings` > 0),
  `steps` text NOT NULL,
  `photo` varchar(250) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `authorId` (`authorId`),
  KEY `categoryId` (`categoryId`),
  CONSTRAINT `recipes_ibfk_1` FOREIGN KEY (`authorId`) REFERENCES `users` (`id`),
  CONSTRAINT `recipes_ibfk_2` FOREIGN KEY (`categoryId`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `recipes` WRITE;
/*!40000 ALTER TABLE `recipes` DISABLE KEYS */;
INSERT INTO `recipes` VALUES (1,5,5,'Пицца с томатами и двумя сырами',25,4,'Раскатайте тесто, выложите томаты и моцареллу. Посыпьте тёртым пармезаном. Выпекайте при 220 °C до румяной корочки и добавьте листочки базилика.','tile:8'),(2,6,4,'Рис с шампиньонами и сливками',35,3,'Отварите рис. Обжарьте лук и шампиньоны на масле до готовности. Влейте сливки и смешайте с рисом.','tile:7'),(3,4,1,'Тост с фетой и авокадо',12,2,'Поджарьте хлеб. Разомните авокадо с соком лимона и фетой. Распределите по тостам и положите сверху варёные яйца.','tile:6'),(4,5,6,'Творожный торт с ягодами',180,6,'Прижмите смесь крошки печенья и растопленного масла ко дну формы. Замочите желатин в воде и растворите по инструкции. Вмешайте в творог со сметаной и сахаром. Выложите на основу и охладите до застывания. Украсьте ягодами.','tile:5'),(5,3,4,'Лосось в медово-горчичном соусе',30,2,'Смешайте мёд, горчицу и лимонный сок. Смажьте рыбу соусом и выложите рядом спаржу. Запекайте при 200 °C до готовности рыбы.','tile:4'),(6,6,3,'Морковный суп с имбирём',35,4,'Нарежьте морковь и лук, натрите имбирь. Варите в бульоне до мягкости овощей. Измельчите блендером, влейте сливки и прогрейте.','tile:3'),(7,5,1,'Ванильные сырники с черникой',25,3,'Разомните творог с яйцом и ванильным сахаром, всыпьте муку. Сформируйте сырники и обжарьте на масле до готовности. Подавайте с черникой.','tile:2'),(8,4,2,'Греческий салат с маслинами',15,3,'Крупно нарежьте огурцы и томаты, лук нарежьте полукольцами. Добавьте маслины и кубики феты. Заправьте маслом.','tile:1'),(9,3,4,'Спагетти с грибами и беконом',30,2,'Отварите спагетти. Нарежьте бекон и грибы, обжарьте до готовности. Влейте сливки, добавьте пасту и прогрейте две минуты. Посыпьте пармезаном.','tile:0'),(10,5,5,'Пицца «Маргарита»',30,4,'Раскатайте тесто, выложите томаты и моцареллу. Выпекайте при 240 °C до румяной корочки. Добавьте базилик.','tile:8'),(11,6,4,'Ризотто с грибами',35,2,'Обжарьте грибы, всыпьте рис и постепенно вливайте горячий бульон, помешивая до готовности. Добавьте сыр.','tile:7'),(12,4,1,'Тост с авокадо и яйцом',10,1,'Подрумяньте хлеб, разомните авокадо и выложите на тост. Сверху положите яйцо пашот.','tile:6'),(13,5,6,'Черничный чизкейк',90,8,'Утрамбуйте крошку печенья с маслом в форме. Соедините сыр, яйца и сахар. Вылейте на основу, выпекайте около часа при 150 °C. Остудите и украсьте черникой.','tile:5'),(14,3,4,'Лосось с лимоном и спаржей',25,2,'Выложите рыбу и спаржу на противень. Добавьте масло и лимон. Запекайте при 200 °C до готовности рыбы.','tile:4'),(15,6,3,'Тыквенный крем-суп',40,4,'Нарежьте тыкву и лук, отварите в бульоне до мягкости. Измельчите блендером, влейте сливки и прогрейте.','tile:3'),(16,5,1,'Сырники со свежими ягодами',30,4,'Разомните творог, добавьте яйцо и муку. Сформируйте сырники и обжарьте с обеих сторон до готовности. Подавайте со сметаной и ягодами.','tile:2'),(17,4,2,'Салат с авокадо и фетой',15,2,'Нарежьте овощи и авокадо, раскрошите фету. Заправьте маслом и аккуратно перемешайте.','tile:1'),(18,3,4,'Спагетти карбонара',25,2,'Отварите спагетти. Обжарьте бекон и соедините с пастой. Снимите с огня и вмешайте смесь яиц и тёртого сыра с небольшим количеством горячей воды от пасты.','tile:0');
/*!40000 ALTER TABLE `recipes` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `shopping_checks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shopping_checks` (
  `listId` int(11) NOT NULL,
  `ingredientId` int(11) NOT NULL,
  `unitId` int(11) NOT NULL,
  PRIMARY KEY (`listId`,`ingredientId`,`unitId`),
  KEY `unitId` (`unitId`),
  KEY `ingredientId` (`ingredientId`,`unitId`),
  CONSTRAINT `shopping_checks_ibfk_1` FOREIGN KEY (`listId`) REFERENCES `shopping_lists` (`id`) ON DELETE CASCADE,
  CONSTRAINT `shopping_checks_ibfk_2` FOREIGN KEY (`ingredientId`) REFERENCES `ingredients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `shopping_checks_ibfk_3` FOREIGN KEY (`unitId`) REFERENCES `units` (`id`) ON DELETE CASCADE,
  CONSTRAINT `shopping_checks_ibfk_4` FOREIGN KEY (`ingredientId`, `unitId`) REFERENCES `ingredient_units` (`ingredientId`, `unitId`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `shopping_checks` WRITE;
/*!40000 ALTER TABLE `shopping_checks` DISABLE KEYS */;
/*!40000 ALTER TABLE `shopping_checks` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `shopping_list_recipes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shopping_list_recipes` (
  `listId` int(11) NOT NULL,
  `recipeId` int(11) NOT NULL,
  `servings` int(11) NOT NULL CHECK (`servings` > 0),
  PRIMARY KEY (`listId`,`recipeId`),
  KEY `recipeId` (`recipeId`),
  CONSTRAINT `shopping_list_recipes_ibfk_1` FOREIGN KEY (`listId`) REFERENCES `shopping_lists` (`id`) ON DELETE CASCADE,
  CONSTRAINT `shopping_list_recipes_ibfk_2` FOREIGN KEY (`recipeId`) REFERENCES `recipes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `shopping_list_recipes` WRITE;
/*!40000 ALTER TABLE `shopping_list_recipes` DISABLE KEYS */;
/*!40000 ALTER TABLE `shopping_list_recipes` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `shopping_lists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shopping_lists` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userId` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `userId` (`userId`),
  CONSTRAINT `shopping_lists_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `shopping_lists` WRITE;
/*!40000 ALTER TABLE `shopping_lists` DISABLE KEYS */;
INSERT INTO `shopping_lists` VALUES (1,1),(2,2),(3,3),(4,4),(5,5),(6,6);
/*!40000 ALTER TABLE `shopping_lists` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `units`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `units` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(16) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `units` WRITE;
/*!40000 ALTER TABLE `units` DISABLE KEYS */;
INSERT INTO `units` VALUES (14,'банка'),(16,'веточка'),(1,'г'),(15,'горсть'),(10,'зубчик'),(2,'кг'),(4,'л'),(17,'лист'),(9,'ломтик'),(3,'мл'),(11,'пучок'),(7,'ст. л.'),(8,'стакан'),(13,'упаковка'),(6,'ч. л.'),(5,'шт.'),(12,'щепотка');
/*!40000 ALTER TABLE `units` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(80) NOT NULL,
  `email` varchar(150) NOT NULL,
  `passwordHash` varchar(100) NOT NULL,
  `role` varchar(12) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Александр','author@example.com','$2b$10$qxRhjxKybD.FazDsPnSbSOfe8q4qvauJWZ5S..vYrW7GddHhUwp0C','author'),(2,'Читатель','reader@example.com','$2b$10$qxRhjxKybD.FazDsPnSbSOfe8q4qvauJWZ5S..vYrW7GddHhUwp0C','reader'),(3,'Анна Орлова','chef2@example.com','$2b$10$qxRhjxKybD.FazDsPnSbSOfe8q4qvauJWZ5S..vYrW7GddHhUwp0C','author'),(4,'Мария Соколова','chef3@example.com','$2b$10$qxRhjxKybD.FazDsPnSbSOfe8q4qvauJWZ5S..vYrW7GddHhUwp0C','author'),(5,'Ирина Волкова','chef4@example.com','$2b$10$qxRhjxKybD.FazDsPnSbSOfe8q4qvauJWZ5S..vYrW7GddHhUwp0C','author'),(6,'Павел Козлов','chef5@example.com','$2b$10$qxRhjxKybD.FazDsPnSbSOfe8q4qvauJWZ5S..vYrW7GddHhUwp0C','author');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

