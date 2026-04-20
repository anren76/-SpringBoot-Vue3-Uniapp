CREATE DATABASE IF NOT EXISTS HealthControl;
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS `AppUser`;
CREATE TABLE IF NOT EXISTS `AppUser`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '用户主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `UserName` VARCHAR(20) NULL COMMENT '账号' ,
        `Email` VARCHAR(128) NULL COMMENT '邮箱' ,
        `Password` VARCHAR(60) NULL COMMENT '密码' ,
        `ImageUrls` VARCHAR(128) NULL COMMENT '头像' ,
        `RoleType` INT NULL COMMENT '角色' ,
        `PhoneNumber` VARCHAR(20) NULL COMMENT '手机号码' ,
        `Birth` datetime NULL COMMENT '出生年月' ,
        `Name` VARCHAR(128) NULL COMMENT '名称' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='用户表';

DROP TABLE IF EXISTS `CollectRecord`;
CREATE TABLE IF NOT EXISTS `CollectRecord`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '收藏记录主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `CollectUserId` INT NULL COMMENT '收藏人' ,
        `CollectType` VARCHAR(128) NULL COMMENT '收藏类型' ,
        `RelativeId` INT NULL COMMENT '关联资源' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='收藏记录表';

DROP TABLE IF EXISTS `DietRecord`;
CREATE TABLE IF NOT EXISTS `DietRecord`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '饮食记录主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `FoodId` INT NULL COMMENT '记录食物' ,
        `RecordUserId` INT NULL COMMENT '记录人' ,
        `FoodUnitId` INT NULL COMMENT '食物单位' ,
        `RecordTime` datetime NULL COMMENT '记录时间' ,
        `RecordValue` INT NULL COMMENT '记录值' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='饮食记录表';

DROP TABLE IF EXISTS `Food`;
CREATE TABLE IF NOT EXISTS `Food`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '食物主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `Name` VARCHAR(128) NULL COMMENT '食物名称' ,
        `Cover` VARCHAR(128) NULL COMMENT '封面' ,
        `FoodTypeId` INT NULL COMMENT '食物类型' ,
        `Calories` DOUBLE(20,8) NULL COMMENT '热量' ,
        `Protein` DOUBLE(20,8) NULL COMMENT '蛋白质' ,
        `Carbohydrates` DOUBLE(20,8) NULL COMMENT '糖水化合物' ,
        `Fat` DOUBLE(20,8) NULL COMMENT '脂肪' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='食物表';

DROP TABLE IF EXISTS `FoodType`;
CREATE TABLE IF NOT EXISTS `FoodType`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '食物类型主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `Name` VARCHAR(128) NULL COMMENT '分类名称' ,
        `Sort` INT NULL COMMENT '显示顺序' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='食物类型表';

DROP TABLE IF EXISTS `FoodUnit`;
CREATE TABLE IF NOT EXISTS `FoodUnit`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '食物单位主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `FoodId` INT NULL COMMENT '食物' ,
        `UnitName` VARCHAR(128) NULL COMMENT '单位名称' ,
        `UnitValue` INT NULL COMMENT '单位值' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='食物单位表';

DROP TABLE IF EXISTS `HealthArticle`;
CREATE TABLE IF NOT EXISTS `HealthArticle`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '健康知识主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `Title` VARCHAR(128) NULL COMMENT '标题' ,
        `HealthArticleTypeId` INT NULL COMMENT '分类' ,
        `Cover` VARCHAR(128) NULL COMMENT '封面' ,
        `PublishUserId` INT NULL COMMENT '发布人' ,
        `Content` longtext  NULL COMMENT '内容' ,
        `ViewCount` INT NULL COMMENT '浏览量' ,
        `AuditStatus` INT NULL COMMENT '审核状态枚举(1:待审核,2:审核通过,3:审核失败)' ,
        `AuditTime` datetime NULL COMMENT '审核时间' ,
        `AuditUserId` INT NULL COMMENT '审核人' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='健康知识表';

DROP TABLE IF EXISTS `HealthArticleType`;
CREATE TABLE IF NOT EXISTS `HealthArticleType`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '健康知识分类主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `Name` VARCHAR(128) NULL COMMENT '分类名称' ,
        `Sort` INT NULL COMMENT '显示顺序' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='健康知识分类表';

DROP TABLE IF EXISTS `HealthIndicator`;
CREATE TABLE IF NOT EXISTS `HealthIndicator`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '健康指标主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `Name` VARCHAR(128) NULL COMMENT '指标名称' ,
        `BelongUserId` INT NULL COMMENT '所属人' ,
        `Content` longtext  NULL COMMENT '描述内容' ,
        `Cover` VARCHAR(128) NULL COMMENT '封面' ,
        `IsComm` TINYINT(1) NULL COMMENT '是否公用' ,
        `Threshold` VARCHAR(128) NULL COMMENT '阈值' ,
        `HealthIndicatorTypeId` INT NULL COMMENT '指标归类' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='健康指标表';

DROP TABLE IF EXISTS `HealthIndicatorRecord`;
CREATE TABLE IF NOT EXISTS `HealthIndicatorRecord`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '健康指标记录主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `HealthIndicatorId` INT NULL COMMENT '健康指标' ,
        `HealthIndicatorTypeId` INT NULL COMMENT '指标分类' ,
        `RecordUserId` INT NULL COMMENT '记录人' ,
        `RecordTime` datetime NULL COMMENT '记录时间' ,
        `RecordValue` DOUBLE(20,8) NULL COMMENT '记录值' ,
        `IsAbnormity` VARCHAR(20) NULL COMMENT '是否异常' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='健康指标记录表';

DROP TABLE IF EXISTS `HealthIndicatorType`;
CREATE TABLE IF NOT EXISTS `HealthIndicatorType`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '健康指标分类主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `Name` VARCHAR(128) NULL COMMENT '分类名称' ,
        `BelongUserId` INT NULL COMMENT '所属人' ,
        `IsComm` TINYINT(1) NULL COMMENT '是否公用' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='健康指标分类表';

DROP TABLE IF EXISTS `HealthNotice`;
CREATE TABLE IF NOT EXISTS `HealthNotice`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '健康提醒主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `PublishUserId` INT NULL COMMENT '提醒人' ,
        `Content` VARCHAR(128) NULL COMMENT '提醒内容' ,
        `Title` VARCHAR(128) NULL COMMENT '提醒标题' ,
        `Num` INT NULL COMMENT '提醒次数' ,
        `RemindTime` datetime NULL COMMENT '提醒时间' ,
        `RemindType` VARCHAR(128) NULL COMMENT '提醒方式' ,
        `IsRemind` TINYINT(1) NULL COMMENT '是否提醒' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='健康提醒表';

DROP TABLE IF EXISTS `LikeRecord`;
CREATE TABLE IF NOT EXISTS `LikeRecord`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '点赞记录主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `LikeUserId` INT NULL COMMENT '点赞人' ,
        `LikeType` VARCHAR(128) NULL COMMENT '点赞类型' ,
        `RelativeId` VARCHAR(128) NULL COMMENT '关联' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='点赞记录表';

DROP TABLE IF EXISTS `MessageNotice`;
CREATE TABLE IF NOT EXISTS `MessageNotice`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '消息通知主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `Title` VARCHAR(128) NULL COMMENT '通知标题' ,
        `UserId` INT NULL COMMENT '接受人' ,
        `RelationNo` VARCHAR(128) NULL COMMENT '关联单号' ,
        `Type` VARCHAR(128) NULL COMMENT '类型' ,
        `Content` VARCHAR(1024) NULL COMMENT '通知内容' ,
        `IsSend` TINYINT(1) NULL COMMENT '是否发送' ,
        `PlanSendTime` datetime NULL COMMENT '计划发送时间' ,
        `ActualSendTime` datetime NULL COMMENT '实际发送时间' ,
        `TargetKey` VARCHAR(128) NULL COMMENT '目标' ,
        `ResultMsg` VARCHAR(128) NULL COMMENT '发送结果' ,
        `IsSuccess` TINYINT(1) NULL COMMENT '是否成功' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='消息通知表';

DROP TABLE IF EXISTS `Recipe`;
CREATE TABLE IF NOT EXISTS `Recipe`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '食谱主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `Title` VARCHAR(128) NULL COMMENT '标题' ,
        `Cover` VARCHAR(128) NULL COMMENT '封面' ,
        `ImageUrls` VARCHAR(128) NULL COMMENT '详细图' ,
        `Content` longtext  NULL COMMENT '内容' ,
        `ViewCount` INT NULL COMMENT '浏览量' ,
        `VideoUrl` VARCHAR(128) NULL COMMENT '视频路径' ,
        `AuditUserId` INT NULL COMMENT '审核人' ,
        `PublishUserId` INT NULL COMMENT '发布人' ,
        `AuditTime` datetime NULL COMMENT '审核时间' ,
        `AuditStatus` INT NULL COMMENT '审核状态枚举(1:待审核,2:审核通过,3:审核失败)' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='食谱表';

DROP TABLE IF EXISTS `Sport`;
CREATE TABLE IF NOT EXISTS `Sport`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '运动参考主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `Content` VARCHAR(128) NULL COMMENT '介绍' ,
        `Name` VARCHAR(128) NULL COMMENT '运动名称' ,
        `Cover` VARCHAR(128) NULL COMMENT '封面' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='运动参考表';

DROP TABLE IF EXISTS `SportRecord`;
CREATE TABLE IF NOT EXISTS `SportRecord`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '运动记录主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `SportId` INT NULL COMMENT '运动' ,
        `SportUnitId` INT NULL COMMENT '运动单位' ,
        `RecordUserId` INT NULL COMMENT '记录人' ,
        `RecordTime` datetime NULL COMMENT '记录时间' ,
        `RecordValue` INT NULL COMMENT '记录值' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='运动记录表';

DROP TABLE IF EXISTS `SportUnit`;
CREATE TABLE IF NOT EXISTS `SportUnit`(
        `Id` INT AUTO_INCREMENT NOT NULL COMMENT '运动单位主键',
        `CreationTime` datetime NULL COMMENT '创建时间',
        `SportId` INT NULL COMMENT '运动' ,
        `UnitName` VARCHAR(128) NULL COMMENT '单位名称' ,
        `UnitValue` DOUBLE(20,8) NULL COMMENT '单位值' ,
        `Calories` DOUBLE(20,8) NULL COMMENT '热量' ,
 		 PRIMARY KEY (`Id`) USING BTREE
  
)ENGINE = InnoDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT='运动单位表';





  ALTER TABLE `CollectRecord` ADD FOREIGN KEY (`CollectUserId`) REFERENCES `AppUser`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `DietRecord` ADD FOREIGN KEY (`FoodId`) REFERENCES `Food`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `DietRecord` ADD FOREIGN KEY (`FoodUnitId`) REFERENCES `FoodUnit`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `DietRecord` ADD FOREIGN KEY (`RecordUserId`) REFERENCES `AppUser`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `Food` ADD FOREIGN KEY (`FoodTypeId`) REFERENCES `FoodType`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `FoodUnit` ADD FOREIGN KEY (`FoodId`) REFERENCES `Food`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `HealthArticle` ADD FOREIGN KEY (`PublishUserId`) REFERENCES `AppUser`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `HealthArticle` ADD FOREIGN KEY (`AuditUserId`) REFERENCES `AppUser`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `HealthArticle` ADD FOREIGN KEY (`HealthArticleTypeId`) REFERENCES `HealthArticleType`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `HealthIndicator` ADD FOREIGN KEY (`BelongUserId`) REFERENCES `AppUser`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `HealthIndicator` ADD FOREIGN KEY (`HealthIndicatorTypeId`) REFERENCES `HealthIndicatorType`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `HealthIndicatorRecord` ADD FOREIGN KEY (`HealthIndicatorId`) REFERENCES `HealthIndicator`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `HealthIndicatorRecord` ADD FOREIGN KEY (`RecordUserId`) REFERENCES `AppUser`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `HealthIndicatorRecord` ADD FOREIGN KEY (`HealthIndicatorTypeId`) REFERENCES `HealthIndicatorType`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `HealthIndicatorType` ADD FOREIGN KEY (`BelongUserId`) REFERENCES `AppUser`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `HealthNotice` ADD FOREIGN KEY (`PublishUserId`) REFERENCES `AppUser`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `LikeRecord` ADD FOREIGN KEY (`LikeUserId`) REFERENCES `AppUser`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `MessageNotice` ADD FOREIGN KEY (`UserId`) REFERENCES `AppUser`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `Recipe` ADD FOREIGN KEY (`PublishUserId`) REFERENCES `AppUser`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `Recipe` ADD FOREIGN KEY (`AuditUserId`) REFERENCES `AppUser`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `SportRecord` ADD FOREIGN KEY (`SportUnitId`) REFERENCES `SportUnit`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `SportRecord` ADD FOREIGN KEY (`RecordUserId`) REFERENCES `AppUser`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `SportRecord` ADD FOREIGN KEY (`SportId`) REFERENCES `Sport`(`Id`) ON DELETE SET NULL;
  ALTER TABLE `SportUnit` ADD FOREIGN KEY (`SportId`) REFERENCES `Sport`(`Id`) ON DELETE SET NULL;

  INSERT INTO appuser
  (CreationTime, UserName,Password, RoleType, Name)
  VALUES(CURRENT_TIMESTAMP, 'admin','MD521232f297a57a5a743894a0e4a801fc3',1,'管理员');



