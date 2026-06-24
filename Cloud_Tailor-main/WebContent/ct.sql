/*
SQLyog Community v13.3.0 (64 bit)
MySQL - 8.0.42 : Database - cloudtailor
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`cloudtailor` /*!40100 DEFAULT CHARACTER SET latin1 */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `cloudtailor`;

/*Table structure for table `adminlogin` */

DROP TABLE IF EXISTS `adminlogin`;

CREATE TABLE `adminlogin` (
  `u` varchar(100) NOT NULL,
  `p` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`u`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `adminlogin` */

insert  into `adminlogin`(`u`,`p`) values 
('hdadmin21@gmail.com','HDadmin@21');

/*Table structure for table `carttemp` */

DROP TABLE IF EXISTS `carttemp`;

CREATE TABLE `carttemp` (
  `cartid` int NOT NULL AUTO_INCREMENT,
  `pid` varchar(100) DEFAULT NULL,
  `pdesc` varchar(100) DEFAULT NULL,
  `rate` decimal(10,2) DEFAULT NULL,
  `gst` decimal(5,2) DEFAULT NULL,
  `pic` varchar(100) DEFAULT NULL,
  `emailid` varchar(100) DEFAULT NULL,
  `statu` varchar(100) DEFAULT NULL,
  `productid` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`cartid`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=latin1;


/*Table structure for table `contactus` */

DROP TABLE IF EXISTS `contactus`;

CREATE TABLE `contactus` (
  `names` varchar(100) DEFAULT NULL,
  `emailid` varchar(100) DEFAULT NULL,
  `ph` varchar(100) DEFAULT NULL,
  `message` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;


/*Table structure for table `custom` */

DROP TABLE IF EXISTS `custom`;

CREATE TABLE `custom` (
  `Id` varchar(100) NOT NULL,
  `Name` varchar(100) DEFAULT NULL,
  `Emailid` varchar(100) DEFAULT NULL,
  `Address` varchar(100) DEFAULT NULL,
  `Mobile` varchar(100) DEFAULT NULL,
  `Images` varchar(100) DEFAULT NULL,
  `Material` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Accessories` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Requirement` text,
  `Dates` date DEFAULT NULL,
  `Status` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;



/*Table structure for table `feedback` */

DROP TABLE IF EXISTS `feedback`;

CREATE TABLE `feedback` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fname` varchar(100) DEFAULT NULL,
  `feedback` varchar(100) DEFAULT NULL,
  `ph` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `rating` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;


/*Table structure for table `payment2` */

DROP TABLE IF EXISTS `payment2`;

CREATE TABLE `payment2` (
  `paymentid` int NOT NULL AUTO_INCREMENT,
  `billno` varchar(100) DEFAULT NULL,
  `productid` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `bdate` date DEFAULT NULL,
  `famt` decimal(10,2) DEFAULT NULL,
  `emailid` varchar(100) DEFAULT NULL,
  `fullname` varchar(100) DEFAULT NULL,
  `addr` varchar(100) DEFAULT NULL,
  `ph` varchar(100) DEFAULT NULL,
  `status` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`paymentid`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=latin1;


/*Table structure for table `product` */

DROP TABLE IF EXISTS `product`;

CREATE TABLE `product` (
  `pid` varchar(100) NOT NULL,
  `pdesc` varchar(500) DEFAULT NULL,
  `rate` decimal(10,2) DEFAULT NULL,
  `pic` varchar(100) DEFAULT NULL,
  `Category` varchar(100) DEFAULT NULL,
  `gst` decimal(5,2) DEFAULT NULL,
  `size` varchar(100) DEFAULT NULL,
  `stock` int DEFAULT NULL,
  PRIMARY KEY (`pid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `product` */

insert  into `product`(`pid`,`pdesc`,`rate`,`pic`,`Category`,`gst`,`size`,`stock`) values 
('BP-1','Dark Navy Blue Thread Embroidered Palazzo Suit ',11499.00,'pwe1.jpg','partywear',3.00,'M',42),
('BP-11','White Sequins Embroidered Lehenga',20399.00,'pwe2.jpg','partywear',3.00,'L',85),
('BP-12','Dusty Pink Sequins Embroidered Net Gown ',38999.00,'pwe3.jpg','partywear',3.00,'L',67),
('BP-13','Multicolor Bead Embroidered Silk Salwar Kameez ',12299.00,'pwe4.jpg','partywear',3.00,'L',56),
('BP-14','Green Zardosi Embroidered Silk Designer Salwars',12299.00,'pwe5.jpg','partywear',3.00,'M',451),
('BP-15','pink Indo Western Dress',6699.00,'pwe6.jpg','partywear',5.00,'',40),
('BP-16','Olive Branch Green Sequins Embroidered Crop Top Suit',7599.00,'pwe7.jpg','partywear',3.00,'L',333),
('BP-17','Dark Navy Blue Cutdana Embroidered Gown',35899.00,'pwe8.jpg','partywear',3.00,'L',567),
('BP-18','Dark Peacock Green Stone Embroidered Salwar Kameez ',13899.00,'pwe9.jpg','partywear',3.00,'L',42),
('BP-19','Grey Rayon Straight Printed Jumpsuit',2299.00,'cas1.jpg','casualwear',3.00,'L',345),
('BP-2','Lilac Anarkail With Bow Dupatta',16999.00,'rentd3.jpg','rentaldress',3.00,'XL',6),
('BP-20','Black Straight Printed Kurta',1999.00,'cas2.jpg','casualwear',3.00,'M',24),
('BP-21','White Asymmetric Printed Short Kurti',999.00,'cas3.jpg','casualwear',3.00,'XL',234),
('BP-22','Grey sweatshirt',899.00,'casu4.jpg','casualwear',3.00,'XL',345),
('BP-23','Navy Rayon Printed Jumpsuit',1499.00,'cas5.jpg','casualwear',3.00,'XL',489),
('BP-24','Black Puff sleeved wrap dress',2299.00,'cas6.jpeg','casualwear',3.00,'XL',370),
('BP-25','Pleated chiffon skirt ',2699.00,'cas7.jpeg','casualwear',3.00,'XL',560),
('BP-26','white shirt with Pink Stripes',899.00,'cas8.jpg','casualwear',3.00,'XL',561),
('BP-27','yellow croped oversized hoodie',899.00,'cas9.jpg','casualwear',3.00,'M',338),
('BP-28','Wine Embellished Lehanga Set ',24999.00,'rentd1.jpg','rentaldress',3.00,'M',9),
('BP-29','Baby Pink Anarkail',18999.00,'rentd2.jpg','rentaldress',3.00,'L',9),
('BP-3','Metallica Green Gown',45999.00,'rentd4.jpg','rentaldress',3.00,'XL',4),
('BP-30','Comfortable printed kurti with a modern design, perfect for everyday wear.',599.00,'Casualwear7.jpg','casualwear',5.00,'M',20),
('BP-32','Embroidered Dusty Pink Gown',8599.00,'rentd5.jpg','rentaldress',3.00,'M',3),
('BP-4','Pastel Blue Sequins Embroidered Suit',10099.00,'ew4.jpg','ethnicwear',3.00,'L',566),
('BP-5','Red & Pink Printed Silk Anarkali Salwar ',11499.00,'ew5.jpg','ethnicwear',3.00,'L',444),
('BP-6','Peru Brown Sequins Embroidered Net Lehenga',30999.00,'ew6.jpg','ethnicwear',3.00,'L',45),
('BP-7','Crimson Pink Sequins Embroidered Silk Lehenga',11499.00,'ew7.jpg','ethnicwear',3.00,'M',344),
('BP-8','Pink Beige Stone Embroidered Net Lehenga',25999.00,'ew8.jpg','ethnicwear',3.00,'M',233),
('BP-9','Dusty Mint Green Resham Embroidered Silk Jacket Lehenga',37999.00,'ew9.jpg','ethnicwear',3.00,'M',22);

/*Table structure for table `signup` */

DROP TABLE IF EXISTS `signup`;

CREATE TABLE `signup` (
  `emailid` varchar(100) NOT NULL,
  `fullname` varchar(100) DEFAULT NULL,
  `pwd` varchar(100) DEFAULT NULL,
  `addr` varchar(100) DEFAULT NULL,
  `ph` varchar(100) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  PRIMARY KEY (`emailid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
