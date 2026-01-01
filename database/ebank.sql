/*
SQLyog Ultimate v11.11 (32 bit)
MySQL - 5.5.5-10.1.31-MariaDB : Database - ebank
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`ebank` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `ebank`;

/*Table structure for table `deposit` */

DROP TABLE IF EXISTS `deposit`;

CREATE TABLE `deposit` (
  `fname` varchar(100) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `accno` varchar(100) DEFAULT NULL,
  `amount` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `deposit` */

insert  into `deposit`(`fname`,`username`,`accno`,`amount`) values ('Shankari','Shankari','761278247',0),('Shankari','SubaSri','123456789009876',0),('Shankari','Shankariselva','123456789009872',0),('ujGtvj8OjPs=','GptwQgmkrbqoJc7cehl+gg==','p6sV3oQTTMNWrQ2gXuC2/A==',0),('82A/bVrobEw=','kfvsyywRHKU=','p6sV3oQTTMOu+GRAFuT70A==',0),('lOvv1LyR/UE=','1TB7GBjynsM=','p6sV3oQTTMNKCnYGCHsvgw==',0);

/*Table structure for table `fd` */

DROP TABLE IF EXISTS `fd`;

CREATE TABLE `fd` (
  `fdno` varchar(100) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `accno` varchar(100) DEFAULT NULL,
  `famount` varchar(100) DEFAULT NULL,
  `fd` varchar(100) DEFAULT NULL,
  `si` varchar(100) DEFAULT NULL,
  `tfd` varchar(100) DEFAULT NULL,
  `date` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `fd` */

insert  into `fd`(`fdno`,`username`,`accno`,`famount`,`fd`,`si`,`tfd`,`date`) values ('FD6517958','kfvsyywRHKU=','p6sV3oQTTMOu+GRAFuT70A==','90.0','3.0','2.97','92.97','ENaigTJz7jVELTQiIPZ1RJX1yF71oMalIIpN3Jb6WCA='),('FD280626','kfvsyywRHKU=','p6sV3oQTTMOu+GRAFuT70A==','90.0','3.0','2.97','92.97','ENaigTJz7jVELTQiIPZ1RJX1yF71oMalIIpN3Jb6WCA='),('FD9833661','kfvsyywRHKU=','p6sV3oQTTMOu+GRAFuT70A==','100.0','3.0','3.3','103.3','ENaigTJz7jWkzWklXsJgofC2LujH6bgVIIpN3Jb6WCA='),('FD5177354','kfvsyywRHKU=','p6sV3oQTTMOu+GRAFuT70A==','90.0','6.0','5.94','95.94','ENaigTJz7jUuNPtGFY3+OUsNbx88r8l6IIpN3Jb6WCA='),('FD4610807','kfvsyywRHKU=','p6sV3oQTTMOu+GRAFuT70A==','90.0','6.0','5.94','95.94','ENaigTJz7jUuNPtGFY3+OUsNbx88r8l6IIpN3Jb6WCA='),('FD4658957','kfvsyywRHKU=','p6sV3oQTTMOu+GRAFuT70A==','90.0','6.0','5.94','95.94','ENaigTJz7jUuNPtGFY3+OUsNbx88r8l6IIpN3Jb6WCA=');

/*Table structure for table `info` */

DROP TABLE IF EXISTS `info`;

CREATE TABLE `info` (
  `id` int(90) NOT NULL AUTO_INCREMENT,
  `fname` varchar(100) DEFAULT NULL,
  `mname` varchar(90) DEFAULT NULL,
  `lname` varchar(90) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `accno` varchar(100) DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `otp` varchar(30) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `mno` varchar(90) DEFAULT NULL,
  `fd` varchar(90) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;

/*Data for the table `info` */

insert  into `info`(`id`,`fname`,`mname`,`lname`,`username`,`password`,`accno`,`amount`,`otp`,`email`,`mno`,`fd`) values (8,'ujGtvj8OjPs=','UBYIXwlvLlI=','UBYIXwlvLlI=','GptwQgmkrbqoJc7cehl+gg==','GptwQgmkrbqoJc7cehl+gg==','p6sV3oQTTMNWrQ2gXuC2/A==',0,'57','rbzsYa3dJ4aSpOZ5RBqNiw==','agYRakBB9QVsNrzm1q4ktQ==','JaQDZXBODtI='),(9,'82A/bVrobEw=','s7zqp2dlRv0=','kfvsyywRHKU=','kfvsyywRHKU=','kfvsyywRHKU=','p6sV3oQTTMOu+GRAFuT70A==',100000,'60','VYrHalC3qluFewPttnkSDDv1cachJsLb','agYRakBB9QVsNrzm1q4ktQ==','l3/S5VP547c='),(10,'lOvv1LyR/UE=','NKNbXmN6W7w=','Av6JPc5mo/M=','1TB7GBjynsM=','1TB7GBjynsM=','p6sV3oQTTMNKCnYGCHsvgw==',1000,'88','V6ul5cQ15tGzpkHtDOsmKhbI30gla5sV','gzfstt+6+etmhXXjH8bzVg==','l3/S5VP547c=');

/*Table structure for table `loanview` */

DROP TABLE IF EXISTS `loanview`;

CREATE TABLE `loanview` (
  `rid` varchar(100) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `type` varchar(100) DEFAULT NULL,
  `accno` varchar(100) DEFAULT NULL,
  `camount` varchar(100) DEFAULT NULL,
  `rqamount` varchar(100) DEFAULT NULL,
  `property` varchar(100) DEFAULT NULL,
  `detail` varchar(100) DEFAULT NULL,
  `status` varchar(100) DEFAULT NULL,
  `date` varchar(100) DEFAULT NULL,
  `loanno` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `loanview` */

insert  into `loanview`(`rid`,`username`,`type`,`accno`,`camount`,`rqamount`,`property`,`detail`,`status`,`date`,`loanno`) values ('65','9','f5Q1EgFMbsY=','p6sV3oQTTMOu+GRAFuT70A==','0.0','100000.0','Cn+aBs7IUMkM8ch5Pc5GUA==','YpBmEpD3nLnnvxTLYaULBWKQZhKQ95y5YpBmEpD3nLkSzG1uRsRJ0Q==','Requested','ENaigTJz7jUH6Or+MHNXw/gySmpOj3sKIIpN3Jb6WCA=','null'),('356','9','f5Q1EgFMbsY=','p6sV3oQTTMOu+GRAFuT70A==','0.0','1000.0','Cn+aBs7IUMkM8ch5Pc5GUA==','YpBmEpD3nLlikGYSkPecudz46A5sFPMxJsTakDouIvkSzG1uRsRJ0Q==','Requested','ENaigTJz7jUF+DSw3G3CIC5/L1rvkpNKIIpN3Jb6WCA=','null'),('861','10','f5Q1EgFMbsY=','p6sV3oQTTMNKCnYGCHsvgw==','0.0','100.0','Cn+aBs7IUMkM8ch5Pc5GUA==','NnZePpUK4JIKziubsJunM2KQZhKQ95y5YpBmEpD3nLnwukz9FkmB/Q==','Requested','ENaigTJz7jWFDLFwk4UAKewWZ+WThRVkIIpN3Jb6WCA=','null');

/*Table structure for table `lrequest` */

DROP TABLE IF EXISTS `lrequest`;

CREATE TABLE `lrequest` (
  `rid` varchar(100) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `type` varchar(100) DEFAULT NULL,
  `accno` varchar(100) DEFAULT NULL,
  `camount` varchar(100) DEFAULT NULL,
  `rqamount` varchar(100) DEFAULT NULL,
  `property` varchar(100) DEFAULT NULL,
  `detail` varchar(500) DEFAULT NULL,
  `status` varchar(100) DEFAULT NULL,
  `date` varchar(100) DEFAULT NULL,
  `loanno` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `lrequest` */

insert  into `lrequest`(`rid`,`username`,`type`,`accno`,`camount`,`rqamount`,`property`,`detail`,`status`,`date`,`loanno`) values ('65','9','f5Q1EgFMbsY=','p6sV3oQTTMOu+GRAFuT70A==','0.0','100000.0','Cn+aBs7IUMkM8ch5Pc5GUA==','YpBmEpD3nLnnvxTLYaULBWKQZhKQ95y5YpBmEpD3nLkSzG1uRsRJ0Q==','Requested','ENaigTJz7jUH6Or+MHNXw/gySmpOj3sKIIpN3Jb6WCA=','null'),('356','9','f5Q1EgFMbsY=','p6sV3oQTTMOu+GRAFuT70A==','0.0','1000.0','Cn+aBs7IUMkM8ch5Pc5GUA==','YpBmEpD3nLlikGYSkPecudz46A5sFPMxJsTakDouIvkSzG1uRsRJ0Q==','Requested','ENaigTJz7jUF+DSw3G3CIC5/L1rvkpNKIIpN3Jb6WCA=','null'),('876','9','g4kW50/U7K0=','p6sV3oQTTMOu+GRAFuT70A==','0.0','900.0','w4fPmXbefyQ=','YpBmEpD3nLlikGYSkPecuaPSnvWjsQ7xYpBmEpD3nLldUn326SieVw==','Requested','ENaigTJz7jVnj0Ox6reDDPMZrPR764JwIIpN3Jb6WCA=','null'),('861','10','f5Q1EgFMbsY=','p6sV3oQTTMNKCnYGCHsvgw==','0.0','100.0','Cn+aBs7IUMkM8ch5Pc5GUA==','NnZePpUK4JIKziubsJunM2KQZhKQ95y5YpBmEpD3nLnwukz9FkmB/Q==','Requested','ENaigTJz7jWFDLFwk4UAKewWZ+WThRVkIIpN3Jb6WCA=','null'),('819','10','g4kW50/U7K0=','p6sV3oQTTMNKCnYGCHsvgw==','0.0','100.0','w4fPmXbefyQ=','YpBmEpD3nLlrq53yapTU2qqwvkCvKuw6YpBmEpD3nLlFHyQnNU95yg==','Requested','ENaigTJz7jXsc+bv4ntjAdzXd/jY4ELrIIpN3Jb6WCA=','null');

/*Table structure for table `ministate` */

DROP TABLE IF EXISTS `ministate`;

CREATE TABLE `ministate` (
  `id` varchar(100) DEFAULT NULL,
  `fname` varchar(100) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `accno` varchar(100) DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `time` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `ministate` */

insert  into `ministate`(`id`,`fname`,`username`,`accno`,`amount`,`time`) values ('527','lOvv1LyR/UE=','1TB7GBjynsM=','p6sV3oQTTMNKCnYGCHsvgw==',1000,'YaYp2ztCAhTVfNQdd75DfJA0QHOujddgIIpN3Jb6WCA=');

/*Table structure for table `rd` */

DROP TABLE IF EXISTS `rd`;

CREATE TABLE `rd` (
  `rdno` varchar(100) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `accno` varchar(100) DEFAULT NULL,
  `rdamount` varchar(100) DEFAULT NULL,
  `rd` varchar(100) DEFAULT NULL,
  `si` varchar(100) DEFAULT NULL,
  `tfd` varchar(100) DEFAULT NULL,
  `date` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `rd` */

insert  into `rd`(`rdno`,`username`,`accno`,`rdamount`,`rd`,`si`,`tfd`,`date`) values ('RD9474450','kfvsyywRHKU=','p6sV3oQTTMOu+GRAFuT70A==','12.0','12.0','1.584','145.584','ENaigTJz7jVVeendKBYBuGDygo2YpSGiIIpN3Jb6WCA='),('RD1047725','kfvsyywRHKU=','p6sV3oQTTMOu+GRAFuT70A==','12.0','12.0','1.584','145.584','ENaigTJz7jVVeendKBYBuGDygo2YpSGiIIpN3Jb6WCA='),('RD3376016','kfvsyywRHKU=','p6sV3oQTTMOu+GRAFuT70A==','12.0','12.0','1.584','145.584','ENaigTJz7jVVeendKBYBuGDygo2YpSGiIIpN3Jb6WCA=');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
