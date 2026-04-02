-- phpMyAdmin SQL Dump
-- version 5.1.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 17, 2021 at 02:29 PM
-- Server version: 10.4.18-MariaDB
-- PHP Version: 8.0.5

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `doctor`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbladmin`
--

CREATE TABLE `tbladmin` (
  `adminid` int(11) NOT NULL,
  `username` varchar(200) NOT NULL,
  `password` varchar(200) NOT NULL,
  `emailid` varchar(200) NOT NULL,
  `mobileno` varchar(50) NOT NULL,
  `profilepic` varchar(200) NOT NULL DEFAULT 'user1.png',
  `addedbyid` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbladmin`
--

INSERT INTO `tbladmin` (`adminid`, `username`, `password`, `emailid`, `mobileno`, `profilepic`, `addedbyid`) VALUES
(1, 'khush', 'khush123', 'khushangvyas123@gmail.com', '9427967800', 'user1.png', 1),
(3, 'Kashyap', 'kashyap123', 'kashyap@gmail.com', '8306506218', 'user2.png', 1),
(4, 'Gaurav', 'gagan123', 'gaurav@gmail.com', '7777992789', 'user1.png', 1),
(5, 'bhago', 'bhago123', 'bhago12@gmail.com', '9254698752', 'user1.png', 4),
(7, 'Admin', 'admin123', 'admin@gmail.com', '9874568888', 'user1.png', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tblappointment`
--

CREATE TABLE `tblappointment` (
  `appointmentid` int(11) NOT NULL,
  `doctorid` int(11) NOT NULL,
  `patientid` int(11) NOT NULL,
  `status` int(11) NOT NULL DEFAULT -1,
  `adesc` varchar(500) NOT NULL,
  `createddt` timestamp NOT NULL DEFAULT current_timestamp(),
  `roomstatus` int(11) NOT NULL DEFAULT 0,
  `slotid` int(11) NOT NULL,
  `prequestid` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblappointment`
--

INSERT INTO `tblappointment` (`appointmentid`, `doctorid`, `patientid`, `status`, `adesc`, `createddt`, `roomstatus`, `slotid`, `prequestid`) VALUES
(2, 5, 2, 1, 'Normal Fever', '2021-04-15 06:52:19', 0, 7, ''),
(4, 5, 1, 1, 'Head Ache', '2021-05-06 06:17:12', 1, 8, ''),
(5, 5, 1, 1, 'Body Ache', '2021-05-06 12:13:24', 1, 9, ''),
(6, 5, 1, 0, 'Depression', '2021-05-07 05:43:10', 0, 10, ''),
(7, 5, 1, 1, 'Insomania', '2021-05-24 11:51:16', 0, 10, '7d3b64c33eaa4006b7183599e2a41427'),
(16, 5, 3, 1, 'Feeling Sick..!', '2021-06-11 07:20:36', 0, 17, '1c24b8ab1a504015be44841697d7ea75'),
(17, 5, 1, 1, 'em eevu 6, ke samjh pade 6 but samjhavta nai avadtu', '2021-06-16 12:15:31', 0, 28, '018bde1b50334e31abc59017f95b809d');

-- --------------------------------------------------------

--
-- Table structure for table `tblcasefile`
--

CREATE TABLE `tblcasefile` (
  `casefileid` int(11) NOT NULL,
  `doctorid` int(11) NOT NULL,
  `patientid` int(11) NOT NULL,
  `description` varchar(300) NOT NULL,
  `casedata` mediumtext NOT NULL,
  `createddt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updateddt` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblcasefile`
--

INSERT INTO `tblcasefile` (`casefileid`, `doctorid`, `patientid`, `description`, `casedata`, `createddt`, `updateddt`) VALUES
(1, 1, 1, 'For Dental CheckUp', '<p>This Case File is created for Mukesh&#39;s body aches</p>\r\n', '2021-05-12 06:46:40', '2021-05-12 06:46:40'),
(2, 5, 1, 'For Dental CheckUp', '<p>Dental Checkup! for Mukessh</p>\r\n', '2021-06-15 11:50:03', '2021-06-15 11:50:03'),
(3, 5, 1, 'navi file', '<p>he is sufferinc iashf iuashhdioashio</p>\r\n', '2021-06-16 12:44:47', '2021-06-16 12:44:47');

-- --------------------------------------------------------

--
-- Table structure for table `tblcategory`
--

CREATE TABLE `tblcategory` (
  `categoryid` int(11) NOT NULL,
  `categoryname` varchar(200) NOT NULL,
  `cimage` varchar(500) NOT NULL DEFAULT 'default.png'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblcategory`
--

INSERT INTO `tblcategory` (`categoryid`, `categoryname`, `cimage`) VALUES
(1, 'Ayurvedic', 'ayurvedic.png'),
(2, 'Homeopathy', 'homeopathy.png'),
(3, 'Uerology', 'specialities-01.png\r\n'),
(4, 'Neurology', 'specialities-02.png'),
(5, 'Orthopedic', 'specialities-03.png'),
(6, 'Cardiologist', 'specialities-04.png'),
(7, 'Dentist', 'specialities-05.png'),
(8, 'Psychology', 'psychology.png');

-- --------------------------------------------------------

--
-- Table structure for table `tblcertificate`
--

CREATE TABLE `tblcertificate` (
  `certificateid` int(11) NOT NULL,
  `certificatename` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblcertificate`
--

INSERT INTO `tblcertificate` (`certificateid`, `certificatename`) VALUES
(1, 'BDS'),
(2, 'MBBS'),
(3, 'BHMS'),
(4, 'BAMS');

-- --------------------------------------------------------

--
-- Table structure for table `tblcity`
--

CREATE TABLE `tblcity` (
  `cityid` int(11) NOT NULL,
  `cityname` varchar(200) NOT NULL,
  `stateid` int(11) NOT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblcity`
--

INSERT INTO `tblcity` (`cityid`, `cityname`, `stateid`, `status`) VALUES
(1, 'Surat', 1, 1),
(2, 'Mumbai', 2, 1),
(3, 'Baroda', 1, 1),
(4, 'Bharuch', 1, 1),
(5, 'Dwarka', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tblcomplaint`
--

CREATE TABLE `tblcomplaint` (
  `complaintid` int(11) NOT NULL,
  `doctorid` int(11) NOT NULL,
  `patientid` int(11) NOT NULL,
  `title` varchar(500) NOT NULL,
  `description` varchar(500) NOT NULL,
  `createddt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblcomplaint`
--

INSERT INTO `tblcomplaint` (`complaintid`, `doctorid`, `patientid`, `title`, `description`, `createddt`) VALUES
(3, 2, 1, 'Abcc x', 'the doctor was very bad', '2021-04-23 07:41:41'),
(10, 4, 1, 'boo mathu khay', 'ni chale bo mongo', '2021-06-16 12:11:31');

-- --------------------------------------------------------

--
-- Table structure for table `tbldoctor`
--

CREATE TABLE `tbldoctor` (
  `doctorid` int(11) NOT NULL,
  `userid` int(11) NOT NULL,
  `fullname` varchar(200) NOT NULL,
  `profileimage` varchar(200) NOT NULL DEFAULT 'na.jpg',
  `description` varchar(500) NOT NULL,
  `mobileno` varchar(50) NOT NULL,
  `emailid` varchar(50) NOT NULL,
  `gender` varchar(50) NOT NULL,
  `address` varchar(700) NOT NULL,
  `dob` date NOT NULL,
  `cityid` int(11) NOT NULL,
  `categoryid` int(11) NOT NULL,
  `rtime` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbldoctor`
--

INSERT INTO `tbldoctor` (`doctorid`, `userid`, `fullname`, `profileimage`, `description`, `mobileno`, `emailid`, `gender`, `address`, `dob`, `cityid`, `categoryid`, `rtime`) VALUES
(1, 1, 'Dr. Jhon', 'user3.png', 'I am a doctor', '8994525895', 'doctorrr@gmail.com', 'Male', 'abc app. xyz sheri, surat', '1980-12-12', 1, 1, '2021-04-10 11:34:40'),
(2, 2, 'Dr. abcc', 'user2.png', 'I am Female Doctor I can treat you very well...', '9988556652', 'docto12r@gmail.com', 'Female', 'asaskj kjjsndasd ', '1988-02-20', 2, 2, '2021-06-07 12:48:51'),
(3, 3, 'Dr. xyz', 'user2.png', 'shsndlkn', '8854552222', 'ajajddd@gmail.vom', 'Male', 'xfxfgfgfg', '1980-12-12', 1, 3, '2021-04-13 11:46:31'),
(4, 4, 'Dr.Anil', 'user3.png', 'Hello This is Dr. Anil', '9988556652', 'ajajddd@gmail.vom', 'Male', 'setann gali khatra mahal', '1980-12-12', 2, 5, '2021-06-08 18:25:44'),
(5, 5, 'Dr. Dhruvi', 'user2.png', 'I am a Female Doctor. I can treat you very well.', '8854552222', 'dr_dhruvi@gmail.com', 'Female', 'Ammtem App. Gametem Sheri, Surat.', '1989-01-18', 2, 4, '2021-04-13 11:46:57'),
(6, 6, 'Dr. Jhonny', 'user3.png', 'I am a doctor. I am a dentist. i will make your teeth look good. i am jhonny jhonny yes papa.', '9944266777', 'Jhonny@gmail.com', 'Male', 'ph App., braz Street, LA', '1990-06-07', 1, 3, '2021-04-13 11:47:08'),
(7, 7, 'Dr. Kk', 'user1.png', 'I am a doctor KK. ', '982582582', 'kk123@gmail.com', 'Male', 'Abc App. B. California', '1989-01-18', 2, 5, '2021-04-13 11:47:14'),
(8, 8, 'Dr. Kumar', 'user2.png', 'I am doctor Kumar.', '9988556652', 'docKumar@gmail.com', 'Female', 'asghja, \r\nsdsdsd,\r\n123234,\r\nSan Fransisco.', '1998-10-05', 1, 6, '2021-04-23 12:02:25'),
(12, 20, 'Kashyap', 'na.jpg', 'i am a doctor3', '8888565695', 'kashyap@gmail.com', 'Male', '3/1545 abc, Xyz ...', '2001-12-22', 1, 2, '2021-06-17 05:49:14'),
(13, 22, 'Suman Patel', 'ladydoc.jpg', 'Hello i am Doctor Suman Patel', '9874568888', 'lab1@gmail.com', 'Female', 'ashdkasd,asjdgjasdmasdds', '1977-06-17', 2, 1, '2021-06-08 13:17:58'),
(17, 33, 'Sonali Galiyawala', 'na.jpg', 'I am a good Doc.', '9033488901', 'galiyawalasonali40@gmail.com', 'female', 'Hanuman Street, Sagrampura', '1995-10-12', 4, 4, '2021-06-17 06:05:31');

-- --------------------------------------------------------

--
-- Table structure for table `tbldoctorcertificates`
--

CREATE TABLE `tbldoctorcertificates` (
  `doctorcertificatesid` int(11) NOT NULL,
  `doctorid` int(11) NOT NULL,
  `certificateid` int(11) NOT NULL,
  `certificateimageurl` varchar(500) NOT NULL,
  `universityname` varchar(200) NOT NULL,
  `completionyear` year(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbldoctorcertificates`
--

INSERT INTO `tbldoctorcertificates` (`doctorcertificatesid`, `doctorid`, `certificateid`, `certificateimageurl`, `universityname`, `completionyear`) VALUES
(2, 12, 1, 'psychology.png', 'IINS', 2015),
(3, 2, 1, 'st1.png', 'MIT', 2012),
(4, 2, 2, 'state.png', 'DU', 2010),
(5, 5, 3, 'Screenshot (8).png', 'MMU', 2014),
(6, 17, 2, 'Screenshot (9).png', 'AIIMS', 2016),
(7, 17, 1, 'Screenshot (23).png', 'AIIMS', 2010);

-- --------------------------------------------------------

--
-- Table structure for table `tbldoctorreview`
--

CREATE TABLE `tbldoctorreview` (
  `doctorreviewid` int(11) NOT NULL,
  `doctorid` int(11) NOT NULL,
  `patientid` int(11) NOT NULL,
  `review` varchar(500) NOT NULL,
  `rating` int(11) NOT NULL,
  `createddt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbldoctorreview`
--

INSERT INTO `tbldoctorreview` (`doctorreviewid`, `doctorid`, `patientid`, `review`, `rating`, `createddt`) VALUES
(1, 1, 2, 'Not a bad doctor. ', 3, '2021-04-17 05:30:28'),
(3, 2, 1, 'Very nice experience', 5, '2021-04-17 05:31:32'),
(4, 3, 2, 'Good Treatment..', 4, '2021-04-18 06:23:07'),
(5, 3, 1, 'Best Doctor', 2, '2021-06-04 13:08:48'),
(6, 3, 2, 'Great Experience', 5, '2021-06-04 13:13:03'),
(7, 3, 3, 'Treated Good!', 2, '2021-06-04 13:13:03'),
(19, 13, 3, 'Suman is Average!', 2, '2021-06-10 07:12:22'),
(20, 2, 3, 'Good!', 2, '2021-06-10 11:28:44'),
(21, 1, 3, 'Nice Doctor He is!!', 3, '2021-06-15 11:54:13'),
(22, 4, 1, 'boo kadak 6', 5, '2021-06-16 12:10:51');

-- --------------------------------------------------------

--
-- Table structure for table `tbllabcomplaint`
--

CREATE TABLE `tbllabcomplaint` (
  `labcomplaintid` int(11) NOT NULL,
  `patientid` int(11) NOT NULL,
  `laboratoryid` int(11) NOT NULL,
  `title` varchar(500) NOT NULL,
  `description` varchar(500) NOT NULL,
  `createddt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbllabcomplaint`
--

INSERT INTO `tbllabcomplaint` (`labcomplaintid`, `patientid`, `laboratoryid`, `title`, `description`, `createddt`) VALUES
(3, 1, 2, 'Abusive', 'hello dont fuck with me ', '2021-06-16 12:06:54'),
(4, 1, 2, 'Abusive', 'hello', '2021-06-16 12:08:04');

-- --------------------------------------------------------

--
-- Table structure for table `tbllaboratory`
--

CREATE TABLE `tbllaboratory` (
  `laboratoryid` int(11) NOT NULL,
  `userid` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `emailid` varchar(200) NOT NULL,
  `contactno` varchar(50) NOT NULL,
  `address` varchar(500) NOT NULL,
  `cityid` int(11) NOT NULL,
  `pincode` int(11) NOT NULL,
  `profileimage` varchar(200) NOT NULL,
  `certificate` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbllaboratory`
--

INSERT INTO `tbllaboratory` (`laboratoryid`, `userid`, `name`, `emailid`, `contactno`, `address`, `cityid`, `pincode`, `profileimage`, `certificate`) VALUES
(1, 9, 'CareLab', 'CareLab@gmail.com', '9999874566', 'Amtem sheri, \r\ngametem,\r\nSurat', 1, 395006, 'user1.png\r\n', '0'),
(2, 10, 'Lab1', 'lab1@gmail.com', '9874568888', 'ashdkasd,asjdgjasdmasdds', 2, 966552, '1618075025483.jpg', '0'),
(3, 11, 'Lab12', 'lab2@hotmail.com', '8888565695', '3/1545 abc, Xyz ... ', 1, 395200, 'user2.png', '0'),
(4, 12, 'Lab2', 'lab2@hotmail.com', '8888565695', '3/1545 abc, Xyz ...', 1, 395200, 'IMG_20210403_000243.jpg', '0'),
(5, 27, 'admin', 'lab2@hotmail.com', '8888565695', '3/1545 abc, Xyz ...', 1, 395200, 'psychology.png', 'state.png'),
(6, 29, 'labme', 'lab1@gmail.com', '9874568888', 'ashdkasd,asjdgjasdmasdds', 1, 966552, 'icon-01.png', 'st1.png');

-- --------------------------------------------------------

--
-- Table structure for table `tbllaboratoryavailreports`
--

CREATE TABLE `tbllaboratoryavailreports` (
  `labavailrepid` int(11) NOT NULL,
  `medicalreportid` int(11) NOT NULL,
  `laboratoryid` int(11) NOT NULL,
  `expectedfees` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbllaboratoryavailreports`
--

INSERT INTO `tbllaboratoryavailreports` (`labavailrepid`, `medicalreportid`, `laboratoryid`, `expectedfees`) VALUES
(1, 2, 1, '500'),
(2, 1, 1, '1122');

-- --------------------------------------------------------

--
-- Table structure for table `tbllabpre`
--

CREATE TABLE `tbllabpre` (
  `labpreid` int(11) NOT NULL,
  `labprepdf` varchar(30) NOT NULL,
  `description` varchar(1000) NOT NULL,
  `doctorid` int(11) NOT NULL,
  `patientid` int(11) NOT NULL,
  `createddt` timestamp NOT NULL DEFAULT current_timestamp(),
  `uploadstatus` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbllabpre`
--

INSERT INTO `tbllabpre` (`labpreid`, `labprepdf`, `description`, `doctorid`, `patientid`, `createddt`, `uploadstatus`) VALUES
(1, 'demo.pdf', 'Timepass', 5, 1, '2021-05-17 06:05:18', 1),
(4, 'ckeditor4-export-pdf (1).pdf', 'hemoglobin checkup', 5, 1, '2021-05-18 07:00:26', 1),
(5, '116_CamReady.pdf', 'For Stomach ache', 5, 1, '2021-05-19 07:05:53', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tblmedicalreports`
--

CREATE TABLE `tblmedicalreports` (
  `medicalreportid` int(11) NOT NULL,
  `doctorid` int(11) NOT NULL,
  `patientid` int(11) NOT NULL,
  `reporttitle` varchar(100) NOT NULL,
  `minfees` varchar(50) NOT NULL,
  `maxfees` varchar(50) NOT NULL,
  `status` int(11) NOT NULL,
  `description` varchar(500) NOT NULL,
  `reportpdf` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblmedicalreports`
--

INSERT INTO `tblmedicalreports` (`medicalreportid`, `doctorid`, `patientid`, `reporttitle`, `minfees`, `maxfees`, `status`, `description`, `reportpdf`) VALUES
(1, 3, 2, 'Report', '100', '1100', 1, 'XYZ ABC', 'abc.pdf'),
(2, 5, 3, 'hu che ', '2400', '10000', 1, 'che ave bc', '');

-- --------------------------------------------------------

--
-- Table structure for table `tblpatient`
--

CREATE TABLE `tblpatient` (
  `patientid` int(11) NOT NULL,
  `userid` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `gender` varchar(50) NOT NULL,
  `dob` date NOT NULL,
  `cityid` int(11) NOT NULL,
  `paddress` varchar(500) NOT NULL,
  `bloodgroup` varchar(100) NOT NULL,
  `emailid` varchar(100) NOT NULL,
  `mobileno` varchar(50) NOT NULL,
  `profileimage` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblpatient`
--

INSERT INTO `tblpatient` (`patientid`, `userid`, `name`, `gender`, `dob`, `cityid`, `paddress`, `bloodgroup`, `emailid`, `mobileno`, `profileimage`) VALUES
(1, 13, 'Mukesh', 'Male', '1998-10-05', 1, '5, yes bank, sagrampura', 'B+', 'galiyawalagaurav@gmail.com', '7777992789', 'user3.png'),
(2, 14, 'Chaman', 'Male', '1988-02-20', 2, '2/1338, Sattrar Kotdi, Salabat', 'O+', 'khushangvyas123@gmail.com', '9999454578', 'user1.png'),
(3, 17, 'khushang', 'Male', '2000-01-01', 1, 'Setan Gali, KhatraMahal, Samshan ke saamne', 'A+', 'khush@gmail.com', '8899776655', 'psychology.png');

-- --------------------------------------------------------

--
-- Table structure for table `tblpost`
--

CREATE TABLE `tblpost` (
  `postid` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `doctorid` int(11) NOT NULL,
  `description` varchar(500) NOT NULL,
  `imageurl` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `tblpostimages`
--

CREATE TABLE `tblpostimages` (
  `postimagesid` int(11) NOT NULL,
  `postid` int(11) NOT NULL,
  `imageurl` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `tblroom`
--

CREATE TABLE `tblroom` (
  `roomid` int(11) NOT NULL,
  `roomcode` int(11) NOT NULL,
  `appointmentid` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblroom`
--

INSERT INTO `tblroom` (`roomid`, `roomcode`, `appointmentid`) VALUES
(11, 838488, 5),
(12, 620997, 6),
(14, 229035, 4);

-- --------------------------------------------------------

--
-- Table structure for table `tblslot`
--

CREATE TABLE `tblslot` (
  `slotid` int(11) NOT NULL,
  `starttime` varchar(500) NOT NULL,
  `endtime` varchar(500) NOT NULL,
  `doctorid` int(11) NOT NULL,
  `date` date NOT NULL,
  `appstatus` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblslot`
--

INSERT INTO `tblslot` (`slotid`, `starttime`, `endtime`, `doctorid`, `date`, `appstatus`) VALUES
(7, '08:00', '09:00', 5, '2021-05-24', 1),
(9, '09:05', '09:30', 5, '2021-06-09', 1),
(10, '10:50', '11:50', 5, '2021-05-29', 1),
(11, '10:00', '10:30', 5, '2021-05-26', 0),
(12, '09:00', '09:30', 5, '2021-06-09', 0),
(13, '18:00', '18:30', 5, '2021-06-10', 0),
(14, '19:00', '19:30', 5, '2021-06-10', 0),
(15, '19:00', '19:30', 5, '2021-06-11', 0),
(16, '11:00', '11:30', 5, '2021-06-11', 0),
(17, '09:00', '09:30', 5, '2021-06-12', 1),
(18, '10:00', '11:00', 5, '2021-06-12', 0),
(19, '10:00', '11:00', 5, '2021-06-13', 0),
(20, '12:00', '13:00', 5, '2021-06-13', 0),
(21, '12:00', '13:00', 5, '2021-06-14', 1),
(22, '14:00', '15:00', 5, '2021-06-14', 0),
(23, '14:00', '15:00', 5, '2021-06-15', 0),
(24, '12:00', '12:30', 5, '2021-06-15', 0),
(25, '12:00', '12:30', 5, '2021-06-16', 0),
(26, '08:00', '08:30', 5, '2021-06-16', 0),
(27, '09:00', '10:00', 5, '2021-06-11', 0),
(28, '08:59', '09:29', 5, '2021-06-17', 1),
(29, '12:00', '12:30', 5, '2021-06-17', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tblsocial`
--

CREATE TABLE `tblsocial` (
  `socialid` int(11) NOT NULL,
  `twitter` varchar(500) NOT NULL,
  `facebook` varchar(500) NOT NULL,
  `instagram` varchar(500) NOT NULL,
  `doctorid` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblsocial`
--

INSERT INTO `tblsocial` (`socialid`, `twitter`, `facebook`, `instagram`, `doctorid`) VALUES
(2, 'vgfgukh', 'nkjfnwek', 'bhajap', 5);

-- --------------------------------------------------------

--
-- Table structure for table `tblstate`
--

CREATE TABLE `tblstate` (
  `stateid` int(50) NOT NULL,
  `statename` varchar(200) NOT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblstate`
--

INSERT INTO `tblstate` (`stateid`, `statename`, `status`) VALUES
(1, 'Gujarat', 1),
(2, 'Maharashtra', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbluploadlabpre`
--

CREATE TABLE `tbluploadlabpre` (
  `uploadlabpreid` int(11) NOT NULL,
  `labpreid` int(11) NOT NULL,
  `laboratoryid` int(11) NOT NULL,
  `prequestid` varchar(200) NOT NULL,
  `uploaddate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbluploadlabpre`
--

INSERT INTO `tbluploadlabpre` (`uploadlabpreid`, `labpreid`, `laboratoryid`, `prequestid`, `uploaddate`) VALUES
(1, 1, 1, '', '2021-05-29 12:16:09'),
(2, 4, 1, '819b33ea33644aac8c4b16a49e5ce9f6', '2021-05-29 12:16:09'),
(3, 4, 1, '819b33ea33644aac8c4b16a49e5ce9f6', '2021-06-16 12:17:26');

-- --------------------------------------------------------

--
-- Table structure for table `tbluploadreport`
--

CREATE TABLE `tbluploadreport` (
  `uploadreportid` int(11) NOT NULL,
  `laboratoryid` int(11) NOT NULL,
  `labpreid` int(11) NOT NULL,
  `reporturl` varchar(100) NOT NULL,
  `createddt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbluploadreport`
--

INSERT INTO `tbluploadreport` (`uploadreportid`, `laboratoryid`, `labpreid`, `reporturl`, `createddt`) VALUES
(7, 1, 2, 'Vb. net practical assignment.pdf', '2021-05-31 06:20:21'),
(8, 1, 1, 'chliaj.pdf', '2021-05-31 06:54:39'),
(10, 0, 5, 'gametem.pdf', '2021-06-15 07:30:26');

-- --------------------------------------------------------

--
-- Table structure for table `tbluser`
--

CREATE TABLE `tbluser` (
  `userid` int(11) NOT NULL,
  `username` varchar(200) NOT NULL,
  `password` varchar(200) NOT NULL,
  `status` int(11) NOT NULL,
  `usertype` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbluser`
--

INSERT INTO `tbluser` (`userid`, `username`, `password`, `status`, `usertype`) VALUES
(1, 'abc', 'abc123', 1, 'doc'),
(2, 'kasu', 'kasu123', -1, 'doc'),
(3, 'Dr. Jhonny', 'jhonny123', 1, 'doc'),
(4, 'Anil', 'anil123', 0, 'doc'),
(5, 'Dr. Dhruvi', 'dhruvi123', 1, 'doc'),
(6, 'Dr. Sakshi', 'sakshi123', 1, 'doc'),
(7, 'Dr. Saloni', 'saloni123', 1, 'doc'),
(8, 'Dr.KK', 'kk123', 0, 'doc'),
(9, 'CareLab', 'care12', 1, 'lab'),
(10, 'LaboRa2ry', 'lab123', 1, 'lab'),
(11, 'Lab1', 'lab1222', 1, 'lab'),
(12, 'Lab3', 'lab3123', 1, 'lab'),
(13, 'Mukesh', 'gaurav123', 1, 'pat'),
(14, 'Chaman', 'chaman123', 1, 'pat'),
(15, 'admin', 'wwww', 1, 'pat'),
(17, 'khush', 'khush123', 1, 'pat'),
(18, 'magan', 'aaaa', -1, 'doc'),
(20, 'Kashyap', 'kashyap123', -1, 'doc'),
(22, 'Dr.Kirti', 'kirti123', -1, 'doc'),
(26, 'admin', 'lab123', -1, 'lab'),
(29, 'LabMe', 'labme123', -1, 'lab'),
(33, 'Dr. Sonali', 'sonali123', 1, 'doc');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbladmin`
--
ALTER TABLE `tbladmin`
  ADD PRIMARY KEY (`adminid`);

--
-- Indexes for table `tblappointment`
--
ALTER TABLE `tblappointment`
  ADD PRIMARY KEY (`appointmentid`);

--
-- Indexes for table `tblcasefile`
--
ALTER TABLE `tblcasefile`
  ADD PRIMARY KEY (`casefileid`);

--
-- Indexes for table `tblcategory`
--
ALTER TABLE `tblcategory`
  ADD PRIMARY KEY (`categoryid`);

--
-- Indexes for table `tblcertificate`
--
ALTER TABLE `tblcertificate`
  ADD PRIMARY KEY (`certificateid`);

--
-- Indexes for table `tblcity`
--
ALTER TABLE `tblcity`
  ADD PRIMARY KEY (`cityid`);

--
-- Indexes for table `tblcomplaint`
--
ALTER TABLE `tblcomplaint`
  ADD PRIMARY KEY (`complaintid`);

--
-- Indexes for table `tbldoctor`
--
ALTER TABLE `tbldoctor`
  ADD PRIMARY KEY (`doctorid`);

--
-- Indexes for table `tbldoctorcertificates`
--
ALTER TABLE `tbldoctorcertificates`
  ADD PRIMARY KEY (`doctorcertificatesid`);

--
-- Indexes for table `tbldoctorreview`
--
ALTER TABLE `tbldoctorreview`
  ADD PRIMARY KEY (`doctorreviewid`);

--
-- Indexes for table `tbllabcomplaint`
--
ALTER TABLE `tbllabcomplaint`
  ADD PRIMARY KEY (`labcomplaintid`);

--
-- Indexes for table `tbllaboratory`
--
ALTER TABLE `tbllaboratory`
  ADD PRIMARY KEY (`laboratoryid`);

--
-- Indexes for table `tbllaboratoryavailreports`
--
ALTER TABLE `tbllaboratoryavailreports`
  ADD PRIMARY KEY (`labavailrepid`);

--
-- Indexes for table `tbllabpre`
--
ALTER TABLE `tbllabpre`
  ADD PRIMARY KEY (`labpreid`);

--
-- Indexes for table `tblmedicalreports`
--
ALTER TABLE `tblmedicalreports`
  ADD PRIMARY KEY (`medicalreportid`);

--
-- Indexes for table `tblpatient`
--
ALTER TABLE `tblpatient`
  ADD PRIMARY KEY (`patientid`);

--
-- Indexes for table `tblpost`
--
ALTER TABLE `tblpost`
  ADD PRIMARY KEY (`postid`);

--
-- Indexes for table `tblpostimages`
--
ALTER TABLE `tblpostimages`
  ADD PRIMARY KEY (`postimagesid`);

--
-- Indexes for table `tblroom`
--
ALTER TABLE `tblroom`
  ADD PRIMARY KEY (`roomid`);

--
-- Indexes for table `tblslot`
--
ALTER TABLE `tblslot`
  ADD PRIMARY KEY (`slotid`);

--
-- Indexes for table `tblsocial`
--
ALTER TABLE `tblsocial`
  ADD PRIMARY KEY (`socialid`);

--
-- Indexes for table `tblstate`
--
ALTER TABLE `tblstate`
  ADD PRIMARY KEY (`stateid`);

--
-- Indexes for table `tbluploadlabpre`
--
ALTER TABLE `tbluploadlabpre`
  ADD PRIMARY KEY (`uploadlabpreid`);

--
-- Indexes for table `tbluploadreport`
--
ALTER TABLE `tbluploadreport`
  ADD PRIMARY KEY (`uploadreportid`);

--
-- Indexes for table `tbluser`
--
ALTER TABLE `tbluser`
  ADD PRIMARY KEY (`userid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbladmin`
--
ALTER TABLE `tbladmin`
  MODIFY `adminid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tblappointment`
--
ALTER TABLE `tblappointment`
  MODIFY `appointmentid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `tblcasefile`
--
ALTER TABLE `tblcasefile`
  MODIFY `casefileid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tblcategory`
--
ALTER TABLE `tblcategory`
  MODIFY `categoryid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tblcertificate`
--
ALTER TABLE `tblcertificate`
  MODIFY `certificateid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tblcity`
--
ALTER TABLE `tblcity`
  MODIFY `cityid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tblcomplaint`
--
ALTER TABLE `tblcomplaint`
  MODIFY `complaintid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tbldoctor`
--
ALTER TABLE `tbldoctor`
  MODIFY `doctorid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `tbldoctorcertificates`
--
ALTER TABLE `tbldoctorcertificates`
  MODIFY `doctorcertificatesid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbldoctorreview`
--
ALTER TABLE `tbldoctorreview`
  MODIFY `doctorreviewid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `tbllabcomplaint`
--
ALTER TABLE `tbllabcomplaint`
  MODIFY `labcomplaintid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbllaboratory`
--
ALTER TABLE `tbllaboratory`
  MODIFY `laboratoryid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tbllaboratoryavailreports`
--
ALTER TABLE `tbllaboratoryavailreports`
  MODIFY `labavailrepid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbllabpre`
--
ALTER TABLE `tbllabpre`
  MODIFY `labpreid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tblmedicalreports`
--
ALTER TABLE `tblmedicalreports`
  MODIFY `medicalreportid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblpatient`
--
ALTER TABLE `tblpatient`
  MODIFY `patientid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tblpost`
--
ALTER TABLE `tblpost`
  MODIFY `postid` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tblpostimages`
--
ALTER TABLE `tblpostimages`
  MODIFY `postimagesid` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tblroom`
--
ALTER TABLE `tblroom`
  MODIFY `roomid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tblslot`
--
ALTER TABLE `tblslot`
  MODIFY `slotid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `tblsocial`
--
ALTER TABLE `tblsocial`
  MODIFY `socialid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblstate`
--
ALTER TABLE `tblstate`
  MODIFY `stateid` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbluploadlabpre`
--
ALTER TABLE `tbluploadlabpre`
  MODIFY `uploadlabpreid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbluploadreport`
--
ALTER TABLE `tbluploadreport`
  MODIFY `uploadreportid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tbluser`
--
ALTER TABLE `tbluser`
  MODIFY `userid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
