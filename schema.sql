CREATE TABLE `address` (
  `addr_Id` int(11) NOT NULL AUTO_INCREMENT,
  `addr_province` varchar(20) DEFAULT NULL,
  `addr_city` varchar(20) DEFAULT NULL,
  `addr_area` varchar(20) DEFAULT NULL,
  `addr_detail` varchar(60) DEFAULT NULL,
  `addr_user` int(11) DEFAULT NULL,
  `addr_zipcode` varchar(255) DEFAULT NULL,
  `addr_phone` varchar(255) DEFAULT NULL,
  `addr_nickname` varchar(255) DEFAULT NULL,
  `addr_state` int(11) DEFAULT '1' COMMENT '1 正常 -1删除',
  PRIMARY KEY (`addr_Id`),
  KEY `addr_user` (`addr_user`),
  CONSTRAINT `address_ibfk_1` FOREIGN KEY (`addr_user`) REFERENCES `users` (`user_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8;

CREATE TABLE `admins` (
  `admin_Id` int(11) NOT NULL AUTO_INCREMENT,
  `admin_Name` varchar(255) DEFAULT NULL,
  `admin_Pass` varchar(255) DEFAULT NULL,
  `admin_Phone` varchar(255) DEFAULT NULL,
  `admin_Date` date DEFAULT NULL,
  `admin_State` int(11) DEFAULT '1' COMMENT '1 正常 2禁用 -1删除',
  `admin_Role` int(11) DEFAULT NULL,
  PRIMARY KEY (`admin_Id`),
  KEY `adminId` (`admin_Id`),
  KEY `adminRole` (`admin_Role`),
  CONSTRAINT `admins_ibfk_1` FOREIGN KEY (`admin_Role`) REFERENCES `role` (`role_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

CREATE TABLE `areas` (
  `area_Id` varchar(20) NOT NULL,
  `area_Name` varchar(50) NOT NULL,
  `city_Id` varchar(20) NOT NULL,
  PRIMARY KEY (`area_Id`),
  KEY `areaid` (`area_Id`),
  KEY `cityid` (`city_Id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COMMENT='行政区域县区信息表';

CREATE TABLE `banner` (
  `banner_Id` int(11) NOT NULL AUTO_INCREMENT,
  `banner_Name` varchar(255) DEFAULT NULL,
  `banner_Url` varchar(255) DEFAULT NULL,
  `banner_Img` varchar(255) DEFAULT NULL,
  `banner_State` int(11) DEFAULT '1' COMMENT '1正常 -1删除 2禁用',
  PRIMARY KEY (`banner_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8;

CREATE TABLE `cart` (
  `cart_Id` int(11) NOT NULL AUTO_INCREMENT,
  `cart_Goods` int(11) DEFAULT NULL,
  `cart_Num` int(11) DEFAULT NULL,
  `cart_Price` double DEFAULT NULL,
  `cart_User` int(11) DEFAULT NULL,
  PRIMARY KEY (`cart_Id`),
  KEY `cartGoods` (`cart_Goods`),
  KEY `cartUser` (`cart_User`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`cart_User`) REFERENCES `users` (`user_Id`),
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`cart_Goods`) REFERENCES `goods` (`goods_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8;

CREATE TABLE `cities` (
  `city_Id` varchar(20) NOT NULL,
  `city_Name` varchar(50) NOT NULL,
  `province_Id` varchar(20) NOT NULL,
  PRIMARY KEY (`city_Id`),
  KEY `cityid` (`city_Id`),
  KEY `provinceId` (`province_Id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COMMENT='行政区域地州市信息表';

CREATE TABLE `evaimg` (
  `evaimg_id` int(11) NOT NULL AUTO_INCREMENT,
  `evaimg_name` varchar(255) DEFAULT NULL,
  `eva` int(11) DEFAULT NULL,
  PRIMARY KEY (`evaimg_id`),
  KEY `eva` (`eva`),
  CONSTRAINT `evaimg_ibfk_1` FOREIGN KEY (`eva`) REFERENCES `evaluate` (`eva_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=244 DEFAULT CHARSET=utf8;

CREATE TABLE `evaluate` (
  `eva_Id` int(11) NOT NULL AUTO_INCREMENT,
  `eva_User` int(11) DEFAULT NULL COMMENT '评价的用户',
  `eva_Content` varchar(3000) DEFAULT NULL COMMENT '评价的内容',
  `eva_Date` date DEFAULT NULL,
  `eva_Goods` int(11) DEFAULT NULL,
  `eva_State` int(10) DEFAULT '1' COMMENT '1正常 -1删除',
  `eva_level` int(11) DEFAULT NULL COMMENT '5好评 3中评 1中评',
  PRIMARY KEY (`eva_Id`),
  KEY `evaGoods` (`eva_Goods`),
  KEY `evaUser` (`eva_User`),
  CONSTRAINT `evaluate_ibfk_1` FOREIGN KEY (`eva_User`) REFERENCES `users` (`user_Id`),
  CONSTRAINT `evaluate_ibfk_2` FOREIGN KEY (`eva_Goods`) REFERENCES `goods` (`goods_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=79 DEFAULT CHARSET=utf8;

CREATE TABLE `funs` (
  `fun_Id` int(11) NOT NULL AUTO_INCREMENT,
  `fun_Name` varchar(255) DEFAULT NULL,
  `fun_Url` varchar(255) DEFAULT NULL,
  `fun_Pid` int(11) DEFAULT NULL,
  `fun_Target` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`fun_Id`),
  KEY `fun_Pid` (`fun_Pid`),
  CONSTRAINT `funs_ibfk_1` FOREIGN KEY (`fun_Pid`) REFERENCES `funs` (`fun_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8;

CREATE TABLE `goods` (
  `goods_Id` int(11) NOT NULL AUTO_INCREMENT,
  `goods_Name` varchar(255) DEFAULT NULL,
  `goods_Price` double DEFAULT NULL,
  `goods_Num` int(11) DEFAULT NULL,
  `goods_Type` int(11) DEFAULT NULL,
  `goods_Memory` int(11) DEFAULT NULL,
  `goods_Color` varchar(255) DEFAULT NULL,
  `goods_Img` varchar(50) DEFAULT NULL,
  `goods_State` int(11) DEFAULT '1' COMMENT '1 正常 2热卖 -1删除',
  `goods_Desc` varchar(255) DEFAULT NULL COMMENT '商品描述',
  `goods_volume` int(255) DEFAULT '0' COMMENT '销量',
  PRIMARY KEY (`goods_Id`),
  KEY `goodsType` (`goods_Type`),
  KEY `goods_Memory` (`goods_Memory`),
  CONSTRAINT `goods_ibfk_1` FOREIGN KEY (`goods_Type`) REFERENCES `goods_type` (`type_Id`),
  CONSTRAINT `goods_ibfk_2` FOREIGN KEY (`goods_Memory`) REFERENCES `memory` (`memory_id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8;

CREATE TABLE `goods_type` (
  `type_Id` int(11) NOT NULL AUTO_INCREMENT,
  `type_Name` varchar(255) DEFAULT NULL,
  `type_Pid` int(11) DEFAULT NULL,
  `type_Lv` int(11) DEFAULT '1',
  `type_Path` varchar(255) DEFAULT NULL,
  `type_State` int(11) DEFAULT '1' COMMENT '1为正常 -1删除',
  PRIMARY KEY (`type_Id`),
  KEY `typeState` (`type_State`),
  KEY `type_Pid` (`type_Pid`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8;

CREATE TABLE `guess` (
  `guess_id` int(11) NOT NULL AUTO_INCREMENT,
  `guess_goods` int(11) DEFAULT NULL,
  `guess_num` int(11) DEFAULT NULL,
  `favorite` int(11) DEFAULT '-1' COMMENT '1收藏 -1未收藏',
  `guess_user` int(11) NOT NULL,
  PRIMARY KEY (`guess_id`),
  KEY `guess_goods` (`guess_goods`),
  KEY `guess_user` (`guess_user`),
  CONSTRAINT `guess_ibfk_1` FOREIGN KEY (`guess_goods`) REFERENCES `goods` (`goods_Id`),
  CONSTRAINT `guess_ibfk_2` FOREIGN KEY (`guess_user`) REFERENCES `users` (`user_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=86 DEFAULT CHARSET=utf8;

CREATE TABLE `memory` (
  `memory_id` int(11) NOT NULL AUTO_INCREMENT,
  `memory_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`memory_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8;

CREATE TABLE `order` (
  `order_Id` varchar(255) NOT NULL,
  `order_User` int(11) DEFAULT NULL,
  `order_Date` date DEFAULT NULL,
  `order_Price` double(10,0) DEFAULT NULL,
  `order_State` int(11) DEFAULT '1' COMMENT '-1删除 1 待付款 2待发货 3 待收货 4待评价 5完成',
  `order_UserName` varchar(20) DEFAULT NULL,
  `order_Phone` varchar(20) DEFAULT NULL,
  `order_Address` varchar(100) DEFAULT NULL,
  `order_ExpressNo` varchar(20) DEFAULT NULL COMMENT '快递单号',
  PRIMARY KEY (`order_Id`),
  KEY `orderUser` (`order_User`),
  KEY `orderId` (`order_Id`),
  CONSTRAINT `order_ibfk_1` FOREIGN KEY (`order_User`) REFERENCES `users` (`user_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `order_detail` (
  `detail_Id` int(11) NOT NULL AUTO_INCREMENT,
  `detail_Order` varchar(255) DEFAULT NULL,
  `detail_Goods` int(11) DEFAULT NULL,
  `detail_Price` double DEFAULT NULL,
  `detail_Num` int(11) DEFAULT NULL,
  PRIMARY KEY (`detail_Id`),
  KEY `detailOrder` (`detail_Order`),
  KEY `detailGoods` (`detail_Goods`),
  CONSTRAINT `order_detail_ibfk_1` FOREIGN KEY (`detail_Order`) REFERENCES `order` (`order_Id`),
  CONSTRAINT `order_detail_ibfk_2` FOREIGN KEY (`detail_Goods`) REFERENCES `goods` (`goods_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=147 DEFAULT CHARSET=utf8;

CREATE TABLE `permissions` (
  `permission_role` int(11) DEFAULT NULL,
  `permission_fun` int(11) DEFAULT NULL,
  KEY `permission_role` (`permission_role`),
  KEY `permission_fun` (`permission_fun`),
  CONSTRAINT `permissions_ibfk_1` FOREIGN KEY (`permission_role`) REFERENCES `role` (`role_Id`),
  CONSTRAINT `permissions_ibfk_2` FOREIGN KEY (`permission_fun`) REFERENCES `funs` (`fun_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `provinces` (
  `province_Id` varchar(20) NOT NULL,
  `province_Name` varchar(50) NOT NULL,
  PRIMARY KEY (`province_Id`),
  KEY `provinceid` (`province_Id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COMMENT='省份信息表';

CREATE TABLE `role` (
  `role_Id` int(11) NOT NULL AUTO_INCREMENT,
  `role_Name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`role_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

CREATE TABLE `users` (
  `user_Id` int(11) NOT NULL AUTO_INCREMENT,
  `user_Name` varchar(255) DEFAULT NULL,
  `user_Pass` varchar(255) DEFAULT NULL,
  `user_Phone` varchar(20) DEFAULT NULL,
  `user_Email` varchar(255) DEFAULT NULL,
  `user_State` int(11) DEFAULT '1' COMMENT '1正常 -1删除 2禁用',
  `user_Img` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`user_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8;

CREATE TABLE `zipcode` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `area_Id` varchar(20) NOT NULL,
  `zip` varchar(20) NOT NULL,
  `code` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3145 DEFAULT CHARSET=latin1;