-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 28-10-2025 a las 16:04:12
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `rsyorders`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `call_register`
--

CREATE TABLE `call_register` (
  `id` int(11) NOT NULL,
  `idUser` int(11) NOT NULL,
  `callNroTel` varchar(255) DEFAULT NULL,
  `callNameSender` varchar(255) DEFAULT NULL,
  `callDescription` varchar(255) NOT NULL,
  `callDate` date NOT NULL,
  `callTime` time NOT NULL,
  `isClaim` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `call_register`
--

INSERT INTO `call_register` (`id`, `idUser`, `callNroTel`, `callNameSender`, `callDescription`, `callDate`, `callTime`, `isClaim`) VALUES
(2, 12, '9197958699', 'CUSTOMER DE MOISES', 'FORD F150', '2025-10-13', '20:58:26', 0),
(3, 12, '3368976446', 'Marco Antonio', 'CHEVY TAHOE', '2025-10-13', '20:59:09', 0),
(4, 12, '9194410207', 'Pedro', '2013 Dodge Truck-1500 (1994 Up). 5.7L (VIN T, 8th digit). 25H263', '2025-10-13', '20:59:37', 0),
(5, 11, '4073308026', 'DONALD', 'CHEVY MONTECARLO. NO LO TENEMOS DISPONIBLE.', '2025-10-14', '12:50:29', 0),
(6, 13, '8647497185', 'Axel', 'Dodge Caravan 2012 Tra', '2025-10-14', '13:06:33', 0),
(7, 11, '4342227692', '', 'HONDA ACCORD - 500$ - TRA 2.3', '2025-10-14', '13:06:50', 0),
(8, 14, '9199615349', 'Jose', 'pregunto por faroles y parte delantera del auto', '2025-10-14', '13:23:25', 0),
(9, 11, '9199142487', 'GM AUTOREPAIRS', 'JEEP COMPASS - ENG 2.4 - 1000$', '2025-10-14', '13:26:14', 0),
(10, 11, '9106824280', 'MARCUS JENKINS', '2004 - NISSAN TITAN \nHAY QUE HACERLE REEMBOLSO', '2025-10-14', '13:30:40', 1),
(11, 14, '+19194343689', 'David Auto Repair ', 'Llamo para preguntar una transmisión de una Honda Accord. Comentó que devolvería la llamada para hacer efectiva la compra ', '2025-10-14', '13:47:49', 0),
(12, 14, '+19193207387', '', 'Un señor preguntando para vender su caja de batería. ', '2025-10-14', '13:49:02', 0),
(13, 12, '+19105940096', 'OSMAN', '2018 Hyundai Santa Fe\nEngine\n2.4L (VIN 3, 8th digit)\n1.900\n\nSE LE OFRECIO EL MOTOR DE UN HYUNDAI SONARA DEL MISMO AÑO YA QUE EL DEL SANTA FE ERA MUYBARATO\n\nya sabe del core y la garantia de 90 dìas', '2025-10-14', '15:08:41', 0),
(14, 12, '+19197958699', 'Cliente con nombre raro', 'MOTOR FORD F150 2008\ndijo que llamara despues', '2025-10-14', '15:16:53', 0),
(15, 11, '9842967413', 'UNKNOW', 'Headlights for BMW', '2025-10-14', '16:11:21', 0),
(16, 11, '9196696887', 'UNKNOW', 'GMC ENVOLVY \nENG 4.2L (VIN S, 8th digit). ', '2025-10-14', '16:12:14', 0),
(17, 11, '9842659481', 'ANTHONY', '2015 HYUNDAI - SANTAFE - BATERIA', '2025-10-14', '16:17:50', 0),
(18, 12, '+19108798097', 'Frank', 'No encontramos en carparts lo que buscaba, nisiquiera con el VIN, asì que le enviamos el VIN a el señor jose esperando respuestas directas de la yarda.\n\n1fd4e45p98da50590', '2025-10-14', '16:24:57', 0),
(19, 11, '2676294243', 'MARK DUVALL', 'DODGE DURANGO', '2025-10-14', '17:06:00', 1),
(20, 11, '9195011244', 'ALBIN ', 'ACURA TL - 2006 - TRA - 3.2L AT.', '2025-10-14', '17:09:15', 0),
(21, 11, '9102710849', 'UNKNOW', 'HYUNDAI SONATA - 2017 - 1900$ - ENGINE.', '2025-10-14', '19:47:45', 0),
(22, 11, '919548-3356', 'TERRY', 'SUB URBAN 1500 - AT 4x4 - VA A LA YARDA A PAGAR EL DEPOSITO.', '2025-10-14', '20:46:07', 0),
(23, 11, '9842269450', 'BRIANNA MORRISON', 'FORD ECOSPORT - TRA - 2.0L', '2025-10-15', '12:52:33', 0),
(24, 14, '+13476684960', '', 'pedia bumper y luces', '2025-10-15', '12:57:15', 0),
(25, 11, '9106824280', 'MARCUS JENKINS', 'NISSAN TITAN - CASHAPP: 9107092753\nEric Bullard ', '2025-10-15', '13:21:07', 1),
(26, 11, '9192009522', 'SHEYLA HOWARD', 'Llamo por estatus de su pedido', '2025-10-15', '13:25:29', 0),
(27, 11, '9194410207', 'PEDRO BARTOLO', 'ENG 5.7L (VIN T, 8th digit) - 2500$ - CORE: LO PAGARA - DODGE RAM 1500 -  5.7 L', '2025-10-15', '13:47:44', 0),
(28, 11, '9106318809', 'FRANCEL', '2007 Toyota Camry- Transmission - AT, VIN K (5th digit), (3.5L, 6 cylinder, 2GRFE engine). Quiere otra transmision de un Accord, la tenemos en 950$', '2025-10-15', '14:07:05', 0),
(29, 11, '9192670589', 'BERNARDO CHAVEZ ', 'REEMBOLSO ', '2025-10-15', '14:38:25', 1),
(30, 11, '2522811270', 'CALEB', 'HYUNDAI ELANTRA - 2013 - AT, (1.8L), w/o automatic engine stop and start; Sdn - 400$', '2025-10-15', '15:16:14', 0),
(31, 11, '9105144428', '', '2002 TOYOTA CAMRY - ENG 2.4 - NO TENEMOS - HAY QUE CONSEGUIR UNO ', '2025-10-15', '15:41:46', 0),
(32, 11, '7573257195', 'DEVON TONKAS', 'ENG 5.7L (VIN T, 8th digit)', '2025-10-15', '16:27:08', 0),
(33, 13, '19192882525', 'Alex Sandoval', 'Eng acura tsx 2012', '2025-10-15', '16:28:25', 0),
(34, 11, '9196972675', '1ST CLASS AUTO SALES LLC. ', 'FORD F150 RAPTOR ENG 6.2L, VIN 6, 8th digit)', '2025-10-15', '16:38:27', 0),
(35, 11, '9193169701', 'MARTIN ENGLAND', 'NISSAN SENTRA 2015 - La transmision nueva tambien le salio mala. INTERNAL FAILURE OF THE CVT. ', '2025-10-15', '17:36:41', 1),
(36, 11, '9194343689', 'DAVID', 'VIN: 3GCPCSEA3BG155272\nCHEVY SILVERADO 1500 - TRA AT - 4.8 - 4X2', '2025-10-15', '18:51:29', 0),
(37, 11, '7432428592', 'JC AUTOMOTIVE MECHANIC', 'Alternator - Honda Accord - 2010', '2025-10-15', '19:02:49', 0),
(38, 11, '9194224229', 'KURT', '2016 GMC Truck-Sierra Denali 2500 - Transmission\n1gt12ue82gf239562', '2025-10-15', '19:12:15', 0),
(39, 11, '9197966118', 'ROBIN ', 'AT, 4x4, 5.3L, w/o tow package - GMC SIERRA DENALI 1500', '2025-10-15', '19:19:53', 0),
(40, 11, '9193609819', 'ROBERT BROWN', 'ENG 5.3L (VIN T, 8th digit, 8-323) - SILVERADO 1500', '2025-10-15', '19:51:02', 0),
(41, 11, '9843890182', 'SHAH', 'Headlights, Hood, Grill', '2025-10-15', '20:02:53', 0),
(42, 11, '3367628406', 'UNKNOWN', 'ENG 2.4L (VIN B, 8th digit), (4 speed transmission) - DODGE JOURNEY - 2018 ', '2025-10-15', '20:13:16', 0),
(43, 11, '2527140205', 'RUSTI', 'ENG 2.0L (VIN X, 8th digit, opt LTG) - BUICK REGAL 2015 - 1400$ ', '2025-10-15', '20:29:06', 0),
(44, 11, '9192439989', 'EFRAIN ', 'EL CUERNO DEL CHIVO', '2025-10-15', '21:14:40', 0),
(45, 11, '9198418274', 'UNKNOWN', '2006 - CHEVY TRAILBLAZER - TRA AT 4.2 - 650$ - LLAMO POR EL WHATSAPP - NO TIENE EL MISMO CORE PERO ES DEL MISMO LITRAJE', '2025-10-16', '12:44:59', 0),
(46, 14, '+19195242169', '', 'No sabía como se llamaba la pieza; agregó: “Da vueltas” es la única descripción que dio.', '2025-10-16', '13:15:32', 0),
(47, 14, '19195483356', 'Terry perry ', 'Pregunto por una pieza de Transmisión automatica Suburban 1500 4x4. 1150 $USD. va a llamar de nuevo para efectuar la compra ', '2025-10-16', '13:36:10', 0),
(48, 11, '9193975639', 'ADAM ', '2010 TOYOTA PRIUST ', '2025-10-16', '13:43:55', 0),
(49, 11, '9198714620', 'ANAURIS MEDINA ', 'SILVERADO 1500 - TRA', '2025-10-16', '13:48:45', 0),
(50, 14, '19198714620', 'Medina ', 'Va a buscar su pedido en la yarda ', '2025-10-16', '14:31:51', 0),
(51, 11, '9842688021', 'HYKE ', 'FORD ESCAPE - 2016 - AT, 1.6L, 4x4, from 04/22/14', '2025-10-16', '14:51:45', 1),
(52, 11, '9102603309', 'MIKE ', '2009 CHEVY SILVERADO 1500 - TRA - AT - RECEIPT ', '2025-10-16', '15:04:40', 0),
(53, 11, '9194491877', 'SHAWN ', '2013 FORD FUSION - 2.0 - TRA AT.', '2025-10-16', '15:18:52', 0),
(54, 11, '9842329590', 'MULTISERVICE LLC. ', 'ENG 2.4L (VIN 3, 8th digit) - 1900$ - HYUNDAI SONATA', '2025-10-16', '17:53:38', 0),
(55, 11, '9196372521', 'ALEX FORD', 'HONDA CIVIC - 2009 - FRONT BUMPER ', '2025-10-16', '17:54:41', 0),
(56, 11, '8772767278', '', 'SHIPPING ', '2025-10-16', '18:01:37', 0),
(57, 11, '9192013256', 'UNKNOWN', 'NISSAN SENTRA - AT, (CVT), (1.8L)', '2025-10-16', '18:22:57', 0),
(58, 11, '8322795026', 'ALVARO ', 'REAR DOOR - FORD TRANSIT VAN ', '2025-10-16', '18:47:46', 0),
(59, 11, '2527253920', 'ANADELIA SANTOS', 'AT, 4x2 - GMC SIERRA 1500 - ACEITE QUEMADO Y RESTOS DE METAL EN LA TRANSMISION ', '2025-10-16', '19:32:30', 1),
(60, 11, '2524931179', '', 'TIRES', '2025-10-16', '20:00:07', 0),
(61, 11, '9194271233', '', 'ENG 3.5L, w/o turbo; (VIN 8, 8th digit), oil cooler - FORD TAURUS - Laurelbrook St, Raleigh, NC 27604, EE. UU.', '2025-10-16', '20:32:21', 0),
(62, 11, '9195483356', 'JENALIA', 'AT, 4x4 - 1150$ - CHEVY SUBURBAN 1500 - TIENE EL CORE\n', '2025-10-16', '20:45:41', 0),
(63, 12, '9198890027', 'Keith', 'AT, 4x4, 6.7L (68RFE) - Dodge Ram 2500', '2025-10-17', '12:45:12', 0),
(64, 12, '9843358974', 'Unknown', 'AT Transmission 2008 F250 4x4 - 1FTSW21R78EC90199', '2025-10-17', '13:08:19', 0),
(65, 14, '+1919464820', 'Manuel Garcia', 'pregunto por un motor de una Jeep Grand Cherokee del 1999 - 8 cilindros. 4.7 L. Pero no lo tenemos ', '2025-10-17', '14:09:14', 0),
(66, 12, '2527253920', 'Anabelia', 'Aceite quemado y trozos de metal en Transmision', '2025-10-17', '14:09:55', 1),
(67, 7, '9109903528', 'TYLER', 'DODGE DAKOTA - REAR AXEL ', '2025-10-17', '14:44:55', 0),
(68, 12, '2524143750', 'DANTE', 'RECIBO NUMERO: 0211 - DANTE - F150 - TRANSMISSION - 2WD - 900$', '2025-10-17', '15:12:50', 0),
(69, 12, '2524121987', 'CHEVY TRAILBLAZER', 'VA A LLAMAR CON EL VIN NUMBER', '2025-10-17', '15:15:44', 0),
(70, 15, '2524143750', 'Sr Ford Truck', '2004  Ford Truck-F150 Engine\n\nBuscaba el motor pero no estaba disponible', '2025-10-17', '17:15:26', 0),
(71, 15, '9194443070', 'Dodge Guy', 'Estaba buscando llantas para el camion', '2025-10-17', '17:29:34', 0),
(72, 11, '8573120425', '', 'bumper', '2025-10-17', '17:35:12', 0),
(73, 15, '9842554899', 'El del Silverado', '2011  Chevy Truck-Silverado 1500\nTransmission, llama mañana por la transmision', '2025-10-17', '18:37:47', 0),
(74, 11, '9196507807', 'UNKNOWN', 'NISSAN SENTRA Y CHEVY VAN EXPRESS 1500 - AT, (CVT), (1.8L)', '2025-10-17', '19:15:54', 0),
(75, 15, '9194527462', 'PEDRO', 'ENG 5.3L, VIN Z (8th digit) - GMC YUKON 1500', '2025-10-17', '20:08:16', 0),
(76, 15, '9842659088', '', 'SHEYLA FUSION PREGUNTA POR SU ENTREGA ', '2025-10-17', '20:44:52', 0),
(77, 11, '9808758571', 'ERICK', 'NISSAN VERSA - TRA - AT, CVT (RE0F11A), (Sdn) - $1500 - 24D023', '2025-10-18', '13:09:04', 0),
(78, 11, '2522182328', 'VENDE EL CARRO', '2004 - NO TIENE TITULO - FORD ESCORT', '2025-10-18', '13:25:21', 0),
(79, 11, '9105140993', 'JOHN ', 'ELECTRIC POWER SEAT - CAMRY - 2000 ', '2025-10-18', '13:35:22', 0),
(80, 11, '5708725071', 'VICTOR', '2006 TOYOTA AVALON - SPEAKER ', '2025-10-18', '13:36:30', 0),
(81, 11, '9843260990', '', '2009 - TOYOTA CAMRY HYBRID - TIENE EL TITULO - ENGINE Y TRANSMISSION FUNCIONA - VIN: 4T1BB46KX9U106394 - 3609 Eastern Branch Road, Raleigh, NC 27610, EE. UU.', '2025-10-18', '13:55:42', 0),
(82, 15, '2024970740', 'Lenda', 'Buscaba un acelerador', '2025-10-18', '14:01:46', 0),
(83, 15, '9196982691', 'Jakie', 'Buscaba un alternador', '2025-10-18', '14:06:09', 0),
(84, 11, '9842225880', 'UNKNOWN', 'SE LE SALIO LA LLAMADA', '2025-10-18', '14:27:03', 0),
(85, 11, '9842384205', 'Gabriel', 'Buscaba una pieza que no tenemos disponible', '2025-10-18', '15:09:53', 0),
(86, 15, '2527145499', 'EDWUAR DUPREE ', 'Le dijimos que la transmision estaba dañada. Nos demoramos mucho en entregarsela, ya consiguio otra. Quiere reembolso. \n\nUltimos 4 digitos de la tarjeta: 1913', '2025-10-18', '15:11:05', 1),
(87, 11, '9198020391', 'ROBERT ', '2009 CADILLAC SRX - 3.6L - V6 - 133miles - ENGINE AND TRANSMISSION EN BUEN ESTADO - LAS LLANTAS TIENEN AIRE - VIN: \n', '2025-10-18', '15:30:33', 0),
(88, 15, '9842333698', 'Unknown', 'Pregunto por los faros', '2025-10-18', '16:22:54', 0),
(89, 15, '9195483356', 'Erick', 'Pregunto si la transmision estaba lista', '2025-10-18', '16:28:59', 0),
(90, 11, '9843358974', 'Alan Moriò', 'Esta esperando el jefe en la yarda para que le bajen una transmision, tiene efectivo\n\n', '2025-10-18', '16:44:30', 0),
(91, 15, '8024395523', 'Bob', '2015 Transmission Assembly Subaru Crosstrek - 2.5L,5SP M/T, 91K', '2025-10-18', '17:24:24', 0),
(92, 15, '9103309032', 'Sabra', 'Chevy Sonoma Steering Knuckle', '2025-10-18', '18:04:30', 0),
(93, 15, '9194491877', 'Shawn', '2013 FORD FUSION - 2.0 - TRA AT.\n\nEsta esperando que tengan lista la transmision para hacerle la entrega, espera que este lista antes de las 5pm', '2025-10-18', '19:50:28', 0),
(94, 11, '9193372071', 'FRANCISCO', '2.4L, VIN E (5th digit, 2AZFE engine, 4 cylinder, without hybrid) - TOYOTA CAMRY 2.4 - 2009', '2025-10-20', '12:23:05', 0),
(95, 11, '9848371975', 'CEDRIC', '2015 - NISSA ROGUE - HOOD ', '2025-10-20', '12:43:11', 0),
(96, 11, '2525576030', 'RENDELL MELTON', 'DRIVER JOB - DOWNTRUCK: SI - 50 AÑOS DE EXPERIENCIA', '2025-10-20', '12:50:11', 0),
(97, 15, '+19105144428', 'Paolo', '2014 Engine Kia Optima - 2.4L, VIN C (8th digit)', '2025-10-20', '13:16:18', 0),
(98, 15, '9194786331', 'Maikol', '2011 GMC Truck-Sierra Denali 1500 Transmission - AT, 5.3L, 4x4', '2025-10-20', '13:28:49', 0),
(99, 11, '9197872552', 'AL ', 'HONDA CRV 1998 - TRANSMISION ROTA - COMPRO HACE DOS MESES - LO ENVIAMOS A RALEIGH 5820 Triangle Drive, Raleigh, NC, 27617', '2025-10-20', '13:30:48', 1),
(100, 15, '9804039145', 'Tony', 'Quiere vender un GMC Yukon 2006 llamara mas tarde', '2025-10-20', '13:40:21', 0),
(101, 11, '4078859131', 'HILMY', 'FORD ESCAPE 2015 - TRA - AT, 1.6L, 4x4, from 04/22/14 - VA A LA YARDA A PAGAR EN CASH', '2025-10-20', '13:48:02', 0),
(102, 15, '9199143206', 'CLIENTE DE WHEELZY', 'FORD ESCAPE 2005 - XLT - TERALD PERRY - 721 COOPER RD, RALEIGH, NC, 27601', '2025-10-20', '13:53:13', 0),
(103, 11, '9196565202', 'ALFREDO SOLIS ', 'DIFERENCIAL PARA GMC SIERRA 1998 - 4X2 - TAMBORES - 5 ', '2025-10-20', '13:59:48', 0),
(104, 15, '3366200719', 'Juan', '2006 Ford Truck-F150 Transmission - AT, 8-330 (5.4L), (4R75E), 4x2 Stock 24M111	', '2025-10-20', '14:02:49', 0),
(105, 11, '9195240112', 'BILLY ', '2000 - JEEP GRAND CHEROKEE - ', '2025-10-20', '14:16:37', 0),
(106, 15, '9195483356', '', 'Transmision Suburban 2012', '2025-10-20', '14:23:22', 0),
(107, 15, '9195483356', '', 'Transmision Suburban 2012', '2025-10-20', '14:23:22', 0),
(108, 15, '9195483356', 'Terry', 'Esta esperando que la Transmision de su Chevy Suburban este lista, llamar mas tarde', '2025-10-20', '14:29:14', 0),
(109, 15, '9848371975', 'Noah', 'Buscaba un bumper', '2025-10-20', '15:04:04', 0),
(110, 15, '2525576030', 'Randall', 'Llamo de nuevo para preguntar por el puesto de trabajo', '2025-10-20', '15:12:41', 0),
(111, 15, '9842648977', 'Javier Ramirez', 'Quiere vender un Mazda 2008 195 mil millas', '2025-10-20', '15:16:52', 0),
(112, 11, '3363628399', 'MONICO ', '2003 FORD EXPLORER - 4.0L -  VIN: 1FMZU72KX3UV665128', '2025-10-20', '15:20:40', 0),
(113, 15, '9192364654', 'VRC AUTO', '2015 Transmission Chevy Suburban 1500 - AT, 4x4 Stock 25F279', '2025-10-20', '15:27:33', 0),
(114, 15, '9192009522', 'Sheyla', 'Verifica una orden', '2025-10-20', '15:30:02', 0),
(115, 11, '9199143206', 'CLIENTE DE WHEELZY ', 'FORD EXPLORER ', '2025-10-20', '15:30:34', 0),
(116, 11, '8652374367', 'UNKNOWN', 'ENVIO PARA TENESSE - 650$ - 25H197 - VIN: JN8DR09Y21W585473 - NISSAN PATHFINDER', '2025-10-20', '15:40:44', 0),
(117, 15, '9193337932', 'Jazmine', 'Chevy Cruze Bateria', '2025-10-20', '16:02:54', 0),
(118, 15, '2522262004', 'Joseph', 'Buscaba bumpers para Chevy Cruze 2013', '2025-10-20', '16:16:38', 0),
(119, 15, '9192952260', 'David', '2015 Ford Explorer Engine - 3.5L, w/o turbo; (VIN 8, 8th digit), oil cooler', '2025-10-20', '16:27:54', 0),
(120, 11, '8087258700', 'TIFANNY ', 'CHRYSLER PACIFICA - RHYM - ', '2025-10-20', '16:37:17', 0),
(121, 11, '5167790222', 'UNKNOWN', 'FORD F150 - 2008 - AT, 8-330 (5.4L), (4R75E), 4x2 - 25H262 - 1200$ - SE LE ENVIO EL ZELLE POR MENSAJE - LLAMO LA SEMANA PASADA', '2025-10-20', '17:07:14', 0),
(122, 11, '2522666745', 'NYKEEN JOHNSON ', 'CLASS A - CDR - DRIVER JOB', '2025-10-20', '17:18:20', 0),
(123, 15, '7272537017', 'ALAN', 'FORD F150 - 2012 - TRANSMISION EQUIVOCADA - AUTOMATICA 3.5L - 900$ (?) ', '2025-10-20', '18:01:41', 1),
(124, 15, '9194416422', 'Gilbert', 'Quiere vender un auto chatarra Dodge Dakota 1998', '2025-10-20', '18:02:47', 0),
(125, 11, '2392181296', 'WEDIE MICHELL ', 'SCRAP WIRE - 50 POUNDS - ', '2025-10-20', '18:23:26', 0),
(126, 15, '9192952260', 'David', '2015 Ford Explorer Engine - 3.5L, w/o turbo; (VIN 8, 8th digit), oil cooler llamo para hacer el deposito pero no tiene efectivo.', '2025-10-20', '18:35:06', 0),
(127, 15, '3363438679', 'Salinas', '2006 Ford F150 Transmision 4x2 $700\n\nCompro la transmision personalmente con el Sr Jose, dice que llamo la semana pasada para ver si cuadraban un arreglo con la  transmision, que no jala y hace un ruido', '2025-10-20', '18:53:59', 0),
(128, 11, '9193169701', 'MARTIN ENGLAND', 'REEMBOLSO - 9193169701/MARTIN BRYSON - NISSAN SENTRA TRA 1500$', '2025-10-20', '19:20:40', 0),
(129, 15, '9102603309', 'MIKE', '2009 SILVERADO 1500 - TRANSMISION - PAGO EN CASH - QUIERE UN INVOICE ASI PODRAN PAGARLE A EL ', '2025-10-20', '19:38:08', 0),
(130, 15, '8066461548', 'Joe', 'Buscaba baterias', '2025-10-20', '19:45:43', 0),
(131, 11, '3365750143', 'JULIO', 'DODGE RAM 1500 - CABINA REGULAR - 1800$ - 5.4L ', '2025-10-20', '20:05:27', 0),
(132, 15, '17577843528', 'Twain', 'Honda Pilot 2011 A/C Compressor', '2025-10-20', '20:47:50', 0),
(133, 15, '9842779074', 'Unknown', 'Buscaba partes del cuerpo de Kia 2008', '2025-10-20', '20:53:49', 0),
(134, 11, '9195537050', 'PEPES AUTOSERVICE', 'Left Driver Side fender - 2006 Tahoe ', '2025-10-21', '12:38:11', 0),
(135, 11, '2527562705', 'MEINEKE AUTO CARE', 'FORD F150 - 2005 - AT, 6-255 (4.2L), (4R70E), (4x2)\nVIN: 1FTRF12225NA47356', '2025-10-21', '13:08:14', 0),
(136, 11, '9199286987', 'UNKNOWN', '2000 FORD EXPLORER - 24D030 - 400 - LLAMO SOLO PARA PREGUNTAR', '2025-10-21', '13:32:24', 0),
(137, 15, '2524160886', 'Nick', '2013 Mazda 3 Transmission - AT, 6 speed, (2.0L, with SKYACTIV package), VIN P (8th digit)\n\nLlamara mas tarde se comunicara con el cliente', '2025-10-21', '14:10:17', 0),
(138, 11, '9842397692', 'Acura Guy', '2012 Acura MDX Engine\n\nBuscaba este motor pero no esta disponible', '2025-10-21', '14:27:02', 0),
(139, 15, '9195672881', 'Blair', '2008 Infinity QX56 \n\nBuscaba una pieza de la parte de atras de carroceria', '2025-10-21', '14:57:02', 0),
(140, 15, '2529668603', 'Robert', '2007 Chevy Silverado - Passenger side Door', '2025-10-21', '15:34:33', 0),
(141, 11, '3369865791', 'UNKNOWN', 'FORD F150 - 4.6L (ROMEO) - 1997 - 24F001 - DIJO QUE LLAMARIA DE REGRESO - LO ATENDIO MARCOS', '2025-10-21', '15:42:32', 0),
(142, 15, '3365782293', 'Christian (Martin Automotrix)', 'Llamaba para saber el estado del envio del motor', '2025-10-21', '16:12:06', 0),
(143, 15, '9802074312', 'Gibbon Tire', '2003 Acura RSX Transmission - AT, Base', '2025-10-21', '16:38:51', 0),
(144, 15, '9848371975', 'Nissan Bumper Guy', 'Buscaba un bumper para Nissan', '2025-10-21', '17:04:39', 0),
(145, 15, '9195979740', 'Harrison', '2011 Dodge Truck-1500 Engine - 4.7L (VIN P, 8th digit)', '2025-10-21', '17:26:35', 0),
(146, 11, '9193609819', 'ROBERT BROWN', 'ESTA EN LA YARDA\n', '2025-10-21', '17:28:13', 0),
(147, 15, '2524121987', 'Corenzo Lovick', 'Llamaba para conocer el estado de su pedido', '2025-10-21', '17:37:58', 0),
(148, 15, '8034277340', 'Matthew', '2012 Nissan Rogue Transmission - AT, (CVT) , 4x2 (FWD), two package (4 water cooled transmission lines)\n\nLlamara mas tarde esta interesado', '2025-10-21', '17:56:37', 0),
(149, 15, '7042937294', 'Alan', '2004 Ford Truck-F150 Transmission - Ford Transmission TESTED & RUNS GOOD', '2025-10-21', '18:13:42', 0),
(150, 15, '9195270811', 'Jack', 'RAM 150 2006 Buscaba una pieza que no ofrecemos', '2025-10-21', '18:14:29', 0),
(151, 15, '9105675725', 'Williams Garages', 'En camino para recoger el pedido', '2025-10-21', '18:17:15', 0),
(152, 11, '9843316819', '', '2017 CHEVY CRUZE - RHYM', '2025-10-21', '18:25:48', 0),
(153, 15, '2527253920', 'Anabelia', 'La transmision que le cambiaron tiene un \"convertidor\" pequeño que no funciona con su carro', '2025-10-21', '18:28:05', 0),
(154, 15, '9849898139', 'Unknown', 'Buscaba un espejo', '2025-10-21', '18:36:17', 0),
(155, 15, '3366959118', 'SALVADOR', 'ACURA TL - 2006 - AT, (3.2L) - ', '2025-10-21', '19:55:25', 0),
(156, 15, '9108401875', 'CARIB', '2015 CHEVY SILVERADO 1500 - 5.3L - 24D038 - 2500 - VA A ENVIAR LA DIRECCION POR MENSAJE - VA A PAGAR EL CORE', '2025-10-21', '20:04:53', 0),
(157, 15, '9198920777', 'Brandon', '2005 Ford Explorer Transmission - AT, (4 Dr), exc. Sport Trac; 6 cylinder (4.0L), 4x4 Stock 24M114\n\nLlamara mañana por la transmision', '2025-10-21', '20:29:34', 0),
(158, 15, '3365782293', 'Christian (Martin Automotrix)', 'De nuevo llamo para saber el estado del motor', '2025-10-21', '20:36:52', 0),
(159, 15, '4042935382', '', '2005 ACURA TL - 3.2 - SHIPPING TO GEORGIA', '2025-10-21', '21:07:57', 0),
(160, 15, '4792340425', '', 'SHIPPING TO ARKANSAS - 2005 Ford Truck-F150\nTransmission - 24F029 - 700$ - ', '2025-10-21', '21:23:45', 0),
(161, 11, '9842329590', 'MULTISERVICE LLC. ', 'EL MOTOR DEL SONATA ESTA ROTO Y BOTA ACEITE', '2025-10-22', '12:52:27', 1),
(162, 15, '2524143750', 'Dante', 'FORD F150 2007 Transmission - AT, 8-280 (4.6L), (4R75E), 4x2\n\nEl señor Dante se le entrego una transmision 4.2L y el necesitaba una transmision 4.6L', '2025-10-22', '13:14:13', 1),
(163, 15, '3365782293', 'Christian (Martin Automotrix)', 'Llamo preguntando por el motor, si no llega a las 12 van a querer reembolso', '2025-10-22', '13:35:05', 0),
(164, 11, '9194123928', 'RENNY ', 'FENDER 2019 - BUICK ENCORE ', '2025-10-22', '14:25:28', 0),
(165, 15, '2527253920', 'Anabelia', 'Llamo para preguntar sobre la transmision', '2025-10-22', '15:10:12', 0),
(166, 15, '9103430088', 'Dodge Journey Guy', '2018 Dodge Journey Engine - 2.4L (VIN B, 8th digit), (4 speed transmission)\n\nLlamara mas tarde', '2025-10-22', '16:18:36', 0),
(167, 11, '8434304054', 'UNKNOWN', 'HYUNDAI GENESIS - 2013 - ENG Sdn, 3.8L (VIN D, 8th digit) - 25H196 - 1100$', '2025-10-22', '16:21:45', 0),
(168, 11, '9842607199', 'CAROLINA ', 'CHEVY SILVERADO 2017 1500 - ENG. 4.3L (VIN H, 8th digit, opt LV3) - PREGUNTAR SI TENEMOS DISPONIBLE', '2025-10-22', '16:34:29', 0),
(169, 11, '2524143750', 'DANTE', 'TRANSMISION EQUIVOCADA - NECESITA UNA 4.6 Y LE ENTREGAMOS UNA 4.2 - FORD F150', '2025-10-22', '16:38:29', 0),
(170, 15, '9842424144', 'Mujer de Raleigh', '2009 BMW 750i Engine - (4.4L, twin turbo) Stock 24D077\n\nInteresada, se contactara con su cliente y llamara mas tarde', '2025-10-22', '16:54:34', 0),
(171, 11, '9106519443', '', 'FORD MUSTANG - 2010 - AT, (5 speed), 4.0L (SOHC) -VA A LLAMAR A SU MECANICO Y LLAMA DE REGRESO', '2025-10-22', '17:06:35', 0),
(172, 15, '3368802816', 'Computer guy', 'Buscaba el ECU', '2025-10-22', '17:09:03', 0),
(173, 11, '9195308022', 'UNKNOWN', 'CHEVY SONIC - 2014 - AT, 1.8L, 3.47 ratio (opt FHB)', '2025-10-22', '17:16:21', 0),
(174, 15, '9109205977', 'F150 Guy', '2001 Ford Truck-F150 Engine\n\nBuscaba un motor de Ford F150 pero corto la llamada ', '2025-10-22', '17:18:33', 0),
(175, 15, '2523417771', 'Puerta Guy', 'Buscaba una puerta de piloto para Ford Edge 2015', '2025-10-22', '17:20:15', 0),
(176, 11, '9102146283', '', '2006 HONDA ODDYSEY - TRA - AT, (3.5L), Touring', '2025-10-22', '17:55:51', 0),
(177, 11, '9196916967', '', 'DODGE DART - CLIENTE GROSERO', '2025-10-22', '17:58:41', 0),
(178, 15, '9199951688', 'Bumper Guy Silverado', '2016 Chevy Silverado, buscaba los cinturones y bumpers del carro', '2025-10-22', '17:58:59', 0),
(179, 15, '9198797612', 'El Tahoe Wey', '2001 Chevy Tahoe Engine - 5.3 Chevy engine RUNS GOOD', '2025-10-22', '18:14:24', 0),
(180, 15, '9103641412', 'Magnum Guy', '2005 Dodge Magnum Transmission\n\nCorto porque no queria esperar que sacaran la pieza', '2025-10-22', '18:36:46', 0),
(181, 15, '6452153044', 'Alex Morgan Guy', '1997 Chevy Truck-1500 Series (1988-1999) Engine - 5.3 Chevy engine RUNS GOOD\n\nQueria delivery a Tenessy pero no tiene tarjeta', '2025-10-22', '18:50:45', 0),
(182, 11, '9194942711', 'UNKNOWN', 'ACURA TSX - 2006 - ENG 2.4L, VIN 9, 6th digit) - LLAMARA DE REGRESO - QUIERE DELIVERY A 22 Eric Medlin Rd, Franklinton, NC 27525, EE. UU.', '2025-10-22', '18:59:09', 0),
(183, 15, '9193943067', 'Batteries Guy', 'Buscaba baterias', '2025-10-22', '18:59:49', 0),
(184, 11, '9804039145', 'WHEELZY', 'TOYOTA CAMRY - CLIENTE DE WHEELZY', '2025-10-22', '19:06:56', 0),
(185, 15, '8434466652', 'Eduardo', '2005 Honda Accord - Transmission AT, Cpe, 3.0L', '2025-10-22', '19:21:03', 0),
(186, 15, '9197872552', 'Al', 'Llamaba para verificar el estado de la transmision', '2025-10-22', '19:46:45', 0),
(187, 15, '2527140205', 'Russel Dickon', '2015 Chevy Malibu Engine - 2.0L (VIN X, 8th digit, opt LTG)', '2025-10-22', '20:42:31', 0),
(188, 15, '9193684523', 'Another Door Dude', 'Chevy Silverado 2500 Front Door', '2025-10-23', '12:35:00', 0),
(189, 11, '9103229769', 'EDWUARD ', 'ABS Motor System - Toyota Camry ', '2025-10-23', '13:55:38', 0),
(190, 15, '2527253920', 'Anadelia', 'Me dio la direccion de envio - 1200 North 20th St Lot#23 Morehead City', '2025-10-23', '14:09:09', 0),
(191, 11, '7045360519', '', '1999 Chevy S10 Truck - FM AutoService, Charlotte, Farm Pound. ENG 2.2L (4-134, VIN 4, 8th digit).', '2025-10-23', '15:09:20', 0),
(192, 11, '9194915778', 'JOSE ISRAEL RODRIGUEZ', 'FORD F150 2007 - 4X4 - QUIERE REGRESAR EL CORE - COMPRO HACE UNOS 4 MESES - LLAMAR DE REGRESO - DIJO QUE HUBO UN MALENTENDIDO POR QUE AL PARECER LE DIERON SU TRANSMISION A OTRO COSTUMER ', '2025-10-23', '15:15:14', 0),
(193, 11, '4346888480', 'DALLEN', 'Battery, wheels, scrap cars. Puede pagar en cash y en cheque. Se le dijo que fuera hasta la Yarda a preguntar.', '2025-10-23', '15:23:30', 0),
(194, 11, '9843598031', 'JAVIER SMITH ', '2006 Mercury Mariner - QUIERE VENDERLO - LLAMARA DE REGRESO MAÑANA CON EL VIN', '2025-10-23', '15:27:03', 0),
(195, 15, '9196332416', 'Unknown', 'HONDA ACCORD - ', '2025-10-23', '15:33:36', 0),
(196, 15, '8034772083', 'WILLIE - GIBSON GARAGE ', '2005 FORD F150 - 4.2 - TRANSMISSION - 4X2 - GIBSON GARAGE, SOUTH CAROLINA - 29061, RICHWAY - AT, 6-255 (4.2L), (4R70E), (4x2)', '2025-10-23', '15:46:40', 0),
(197, 15, '9197403267', 'Wheelzy Ford Guy', 'Llamo para reagendar la entrega del carro', '2025-10-23', '15:52:59', 0),
(198, 15, '9198797612', 'El Tahoe Wey', 'Llamo para preguntar por la disponibilidad del motor\n\n2001 Chevy Tahoe Engine - 5.3 Chevy engine RUNS GOOD\n\n$1500 Precio', '2025-10-23', '15:53:43', 0),
(199, 15, '9109851960', 'Scion Wey', '2007 Scion tC Engine - (2.4L, VIN E, 5th digit, 2AZFE engine), from 5/06', '2025-10-23', '16:13:12', 0),
(200, 15, '9192449261', 'El Pana del Tahoe', '2008 Chevy Tahoe Engine - 5.3L, VIN 0 (8th digit, opt LMG)', '2025-10-23', '16:23:01', 0),
(201, 15, '9198012139', '', 'TOYOTA PRIUST - ABS MODULE ', '2025-10-23', '16:28:41', 0),
(202, 11, '9842185448', 'EDUARDO ', 'FORD ECOSPORT 2019 - 4X4 - 2.0 - TRANSMISION ', '2025-10-23', '16:48:52', 0),
(203, 15, '9843347544', 'Ruben Bautista', 'Cliente que tiene problemas con su Motor Ford Truck F150', '2025-10-23', '17:19:48', 0),
(204, 15, '9192365370', 'El Cabezal Wey', '2004 Dodge Truck-1500 (1994 Up) Engine', '2025-10-23', '17:35:38', 0),
(205, 11, '8562204552', 'HONDA ACCORD - 2014', 'FRONT HEADLIGHTS', '2025-10-23', '17:42:38', 0),
(206, 15, '2159664473', 'Guy from Georgia', '2011 Dodge Truck-1500 (1994 Up) Engine - 5.7L (VIN T, 8th digit)\n\nInteresado en comprar el motor, cuadrar agencia de envio a Georgia y contactarse con el\n\nDireccion: 1486 4th Avenue Macon Georgia 31201', '2025-10-23', '18:12:33', 0),
(207, 11, '9102245091', 'DAVID ', 'CADILLAC ESCALADE - 2004 - AT, 6.0L (AWD) - DEJARA EL DEPOSITO EN PERSONA\n', '2025-10-23', '18:15:26', 0),
(208, 15, '9847770489', 'Carlos', '2010 Dodge Caravan Transmission - AT, 3.3L (4 speed)\n\nInteresado llamara mas tarde', '2025-10-23', '18:19:21', 0),
(209, 11, '9196249126', '', 'CHEVY TRUCK SILVERADO 2500 - ENG (6.0L, VIN U, 8th digit, opt LQ4) - 24M079 ', '2025-10-23', '18:53:02', 0),
(210, 15, '8434956895', 'Trans F10 Guy', '2005 Ford Truck-F150 Transmission - AT, 6-255 (4.2L), (4R70E), (4x2)\n\nLlamara mas tarde', '2025-10-23', '18:53:52', 0),
(211, 15, '9193497555', 'Mercedez door Gal', 'Pregunto por puerta de asiento conductor de Mercedez C', '2025-10-23', '19:39:27', 0),
(212, 15, '2524121987', 'Corenzo Lovick', 'Chevy Blazer 1998 ENG (4.3L, 6-262, VIN W, 8th digit)\n\nPreguntaba para saber si el motor esta listo para ser recogido, se le aviso que si y que ira recogerlo mañana en la tarde', '2025-10-23', '19:44:08', 0),
(213, 11, '9196412218', 'ARMANDO ', 'CHEVY SILVERADO 2008 - EL ARNES DEL MOTOR - 5.3, V8 ', '2025-10-23', '19:51:49', 0),
(214, 15, '7574190140', 'Elianna', '1999 GMC Truck-Sierra 1500 (1999 Up) Engine - (4.3L, 6-262, VIN W, 8th digit)', '2025-10-23', '19:52:15', 0),
(215, 15, '5208828551', 'Acura Trns Guy', '2006 Acura TL Transmission - AT, (3.2L) Plus Core', '2025-10-23', '20:09:13', 0),
(216, 15, '9195197556', 'Israel', 'Dodge Truck 5500 2013 Transmision\n\nLlamar en 5 minutos para dar precio', '2025-10-23', '20:34:24', 0),
(217, 15, '9195197556', 'Israel', 'Dodge Truck 5500 Transmision AT 6.7 4x4 $3500\n\nLlamara mañana si ha acordado con su cliente', '2025-10-23', '20:45:32', 0),
(218, 15, '7866728582', 'Albany', '2003  Ford-Crown Vic Transmission - AT, ID 2W7P-AA\n\nLlamara mas tarde si considera comprar la transmision', '2025-10-23', '21:00:58', 0),
(219, 15, '9196565202', 'Alfredo Solis', 'DIFERENCIAL PARA GMC SIERRA 1998 - 4X2 - TAMBORES - 5\n\nPregunta disponibilidad de diferencial', '2025-10-23', '21:01:29', 0),
(220, 11, '9196510051', 'SEAN - ANCHOR AUTO OUTLET ', 'DODGE RAM 1500 - 2014 - ENG. 5.7L (VIN T, 8th digit) - 25G071 - NUMERO ALTERNATIVO : 9196510068 - IRA MAÑANA A LA YARDA A DEJAR EL DEPOSITO - 316 FIELD ST, CARY NC, 27513', '2025-10-23', '21:12:50', 0),
(221, 15, '3368483828', 'Ford Escape Guy', '2018 Ford Escape Transmission - (AT), 2.5L (4x2)\n\nLlamara mañana temprano por la transmision', '2025-10-23', '21:24:49', 0),
(222, 15, '+13873273893', 'Taurus Guy', 'Ford Taurus X Transmission - AT, FWD, 3.16 ratio, ID 7T4P-7000-AC', '2025-10-24', '12:30:00', 0),
(223, 11, '9192717389', 'JOHNNY ', 'Front Door - 2008 - Mercedes GL415 ', '2025-10-24', '12:33:35', 0),
(224, 15, '9802074312', 'Gibbon Tire', '2003 Acura RSX Transmission - AT, Base\n\nQueria saber la actualizacion de estado', '2025-10-24', '12:59:42', 0),
(225, 11, '4132446404', 'UNKNOWN', 'TRANSMISSION - 2011 CHEVY IMPALA -  AT, 3.5L Plus Core', '2025-10-24', '13:35:54', 0),
(226, 15, '9199353415', 'Alan Campus (Errand)', 'FORD F150 2012 Transmission AT 3.5L\n\nLlamo por un problema de motor del F150', '2025-10-24', '14:34:26', 0),
(227, 11, '9108520809', 'GEORGE ', '1.5L - TRANSMISSION - 24D020 - CHEVY MALIBU 2020 ', '2025-10-24', '14:49:57', 0),
(228, 11, '9196341744', 'DODGE CHARGER 2008', 'MODULO', '2025-10-24', '15:09:52', 0),
(229, 15, '9199491904', 'Israel Gonzales', '2005 Ford Explorer Transmission - AT, (4 Dr), exc. Sport Trac; 6 cylinder (4.0L), 4x4 98k Millas $900\n\nLlamara mas tarde si desea comprar', '2025-10-24', '15:14:18', 0),
(230, 11, '9844806838', 'BRITNEY', 'VENTA DE REPUESTOS', '2025-10-24', '15:22:12', 0),
(231, 11, '9194927208', 'UNKNOWN', 'BMW 530i - (3.0L), Xi (AWD) - ', '2025-10-24', '15:41:26', 0),
(232, 15, '9195205842', 'Luterio', '2010 Nissan Rogue Transmission - AT, (CVT), from 10/08, Federal, 4x4 (AWD), tow package (SL Premium Package, paddle shifters)\n\nEl llamara mas tarde', '2025-10-24', '15:45:52', 0),
(233, 15, '9193496332', 'Darrell', 'Llamo para asegurarse de que el numero de la transmision es correcto', '2025-10-24', '15:57:27', 0),
(234, 15, '9194913044', 'Ramon Baez', '2007 Chevy Van Express 2500 - Engine 4.8L VIN V', '2025-10-24', '16:30:56', 0),
(235, 15, '9195914142', 'El vidrio wey', 'Buscaba ventanas', '2025-10-24', '17:42:00', 0),
(236, 11, '7202974184', '', 'ENVIO A COLORADO - AT, 3.7L, 4x2 - JEEP LIBERTY 2011', '2025-10-24', '18:00:45', 0),
(237, 15, '9105016940', 'Silverado TR Guy', '2008  Chevy Truck-Silverado 1500 Transmission - (AT), 4.8L, 4x2, ID CJD', '2025-10-24', '18:08:08', 0),
(238, 15, '9192479544', 'El Parabrisa wey', 'Buscaba parabrisas', '2025-10-24', '18:13:18', 0),
(239, 15, '9197288083', 'ANAURIS MEDINA', 'CHEVROLET	SILVERADO 1500	1999 Transmission AT - Precio 800\n\nLa transmision patina y quiere cambiarla', '2025-10-24', '18:47:17', 1),
(240, 15, '2524121987', 'Corenzo Lovick', 'Se le informo que el motor de 4.3L para CHEVY	BLAZER 1998 esta listo para ser recogido\n\nIra el dia de mañana en la tarde despues del almuerzo', '2025-10-24', '19:39:53', 0),
(241, 15, '6789739594', 'Jay Holmes', '2006 Acura TL Transmission - AT, (3.2L) Plus Core\n\nllamara en unos minutos', '2025-10-24', '19:54:59', 0),
(242, 15, '9842798113', 'JC Auto Sales', 'Compro un motor de Toyota Camry 2000 2.2L por $1000 el 17 de Septiembre, su motor \"se noquea\" suena mal, se tranca y se apaga', '2025-10-24', '20:17:47', 1),
(243, 15, '9847770489', 'Carlos Perez', '2010 Dodge Caravan Transmission - AT, 3.3L (4 speed) \n\nEnviara captura de cash app', '2025-10-24', '20:40:42', 0),
(244, 15, '3527923517', 'Florida Dude', '2019 Ford Fusion Engine - gasoline, 1.5L (VIN D, 8th digit, turbo)\n\nLlamara mas tarde despues de cuadrar con el cliente', '2025-10-24', '21:17:41', 0),
(245, 15, '9193682451', 'Grill Dude', 'Buscaba la parrillera de camion Ford F250', '2025-10-25', '14:08:15', 0),
(246, 15, '2527253920', 'Anadelia', '2002 GMC SIERRA 1500 Transmission AT\n\nLlamaba para saber cuando y donde se le podria llevar la pieza', '2025-10-25', '14:23:18', 0),
(247, 11, '9198890027', 'KAETH SANDERS ', 'DODGE TRUCK 2500 - 2015 - AT, 4x4, 6.7L (68RFE) - TIENE EL CORE Y YA SABE DEL DINERO EN EFECTIVO', '2025-10-25', '14:33:51', 0),
(248, 15, '3364070853', 'Module Dude', 'Buscaba un memory module para Yukon', '2025-10-25', '15:34:49', 0),
(249, 15, '9842728865', 'Window Gal', 'Toyota Corolla 2020 ventana derecha de pasajero', '2025-10-25', '15:56:46', 0),
(250, 11, '7048046728', 'FORD FOCUS 2012 ', 'AT, gasoline - NO LA TENEMOS', '2025-10-25', '16:09:23', 0),
(251, 15, '7805318112', 'Weird Part Dude', 'Buscaba una pieza que no era ni transmision, ni motor, ni diferencial', '2025-10-25', '16:56:13', 0),
(252, 15, '9193904939', 'Volvo Dude', 'Buscaba el radiador para un Volvo', '2025-10-25', '17:08:36', 0),
(253, 15, '3362701808', 'Jetta Dude', '2000 Volkswagen Jetta Transmission - AT, 2.0L, transmission ID EPG\n\nNo queria pagar con tarjeta', '2025-10-25', '17:39:08', 0),
(254, 15, '2527253920', 'Anadelia', 'Preguntaba para saber si su pieza se llevaba a las 9am\na New Bern Saint Pal Catholic Church', '2025-10-25', '18:05:05', 0),
(255, 15, '9194384157', 'Alternator Gal', 'Buscaba un alternador para Nissan', '2025-10-25', '19:56:48', 0),
(256, 15, '5166109668 ', 'Abismael (?', 'Se encuentra en la Yarda', '2025-10-25', '20:21:11', 0),
(257, 11, '9107246261', 'DIEGO', 'CHEVY BLAZE - 2005 - ROCANPIÑO ', '2025-10-27', '12:01:40', 0),
(258, 11, '9102730866', 'ELLIOT ', '2003/2004 FORD F150 - QUIERE VENDERLA - SE LE PEDIO QUE BUSCARA EL VIN NUMBER Y LLAMARA DE REGRESO', '2025-10-27', '13:03:24', 0),
(259, 11, '3365898651', 'EDUARDO ', 'FORD RANGER - 2006 - VIN E - 950$ - 25F162 - 4.0L (VIN E, 8th digit, SOHC, 6-245),4.0L', '2025-10-27', '13:15:26', 0),
(260, 11, '9804039145', 'ANTOINE JAMES ', 'VIN: 1N4AL21E37N450911 - NISSAN ALTIMA 2007 - NO FUNCIONA EL MOTOR PERO SI LA TRANSMISION - LAS LLANTAS ESTAN CON AIRES Y PEGADAS AL CARRO - 3819 Bonnevillect Raleigh, NC, 27606.  VENDE EL CARRO. SIN RECORD LEGAL. Teamworkenterpriseofnc@gmail.com\n', '2025-10-27', '13:50:15', 0),
(261, 11, '9196317730', 'MAURICIO ', 'CHEVY COLORADO - 2004 - CATALIZADORES - NO LO TENEMOS DISPONIBLE ', '2025-10-27', '14:34:51', 0),
(262, 15, '3366959118', 'Salvador Unknown', '2006 Acura TL Transmission AT\n\nQueria conocer el estado de la transmision', '2025-10-27', '14:41:44', 0),
(263, 11, '9192449261', '', 'FORD F150 - ENG - 2007 - LLAMARA CON EL VIN NUMBER - PREGUNTAR NOMBRE', '2025-10-27', '14:46:54', 0),
(264, 15, '2527253920', 'Anadelia Santos', '2002 GMC SIERRA 1500 Transmission AT\n\nPreguntaba para saber si ya salio su envio', '2025-10-27', '15:08:24', 0),
(265, 11, '8436658974', 'BILLYS MOTORS ', 'ENG - 6.0L, VIN G (8th digit, opt L96), (gasoline), Regular Van - billy@tripletmotors.com - NUMERO DE TELEFONO PERSONAL : 8436874608 - VIN: 1GAZG1FG2D1182418', '2025-10-27', '15:16:48', 0),
(266, 11, '8587753394', 'CHRIS ARIZONA ', '1989 DODGE DAKOTA - GAS (?)', '2025-10-27', '15:21:02', 0),
(267, 11, '2294964811', 'ROAD RIDER JOURNEY ', '1995 NISSAN TRUCK - VIN: 1N6HD16S1SC463060 - ENGINE 6 CYLINDER, VG30E, VIN H, 4TH DIGIT, 4X2 - BILLING ADDRESS: WILLIAM H COSBY, 27 WATER AVENUE, SELMA, ALABAMA, 36701.  CONSULTAR CON EL SR. JOSE EL SHIPPING HACIA A ALABAMA', '2025-10-27', '15:43:41', 0),
(268, 15, '9195831428', 'Converter Gal', 'Estaba ofreciendo un convertidor Catalitico para F150 (?', '2025-10-27', '16:00:23', 0),
(269, 11, '2294964811', 'UNKNOWN', 'VIN: 1G1PC5SBOD7199614 - 2013 CHEVY CRUZE - ENG - 1.4L (VIN B, 8th digit, opt LUV), AT - COLGO', '2025-10-27', '16:02:46', 0),
(270, 15, '9843693174', 'Hyundai Dude', 'Buscaba un alternador para Hyundai Santa Fe', '2025-10-27', '16:14:08', 0),
(271, 11, '9197288083', 'ANAURIS MEDINA ', 'TRANSMISION PATINANDO, SLIPPING (sic), recogio hace una semana - 16 de octubre - VIN: 1GCEK19T8XE252238 \n\nTRANSMISION PARA TOYOTA CAMRY 2010 - 4T1BF3EK9AU526653 - 900$ - AT, VIN F (5th digit), (2.5L, 4 cylinder, 2ARFE engine) - PREGUNTAR PRECIO', '2025-10-27', '16:39:59', 0),
(272, 11, '8438171635', 'HARRIS SIMON ', 'HYUNDAI TUCSO - 2018 - ENG1.6L (VIN 2, 8th digit, turbo) - SHIPPING HACIA SOUTH CAROLINA, PREGUNTAR - VIN: KM8J33A29JU804025', '2025-10-27', '16:55:05', 0),
(273, 15, '2522666745', 'Mackine Johnson', 'Quiere aplicar para truck driver, tiene CDR 4 meses de experiencia - 2236 Goose Branch Dr, Rocky Mount, NC 27804, EE. UU.', '2025-10-27', '16:56:46', 0),
(274, 15, '7866225182', 'Edin Castro', '1997 Toyota 4Runner Transmission - AT, 4x4, 6 cylinder\nVIN: JT3HN87R3V0114318', '2025-10-27', '17:16:22', 0),
(275, 11, '2523432269', '', 'passenger side', '2025-10-27', '18:19:48', 0),
(276, 15, '9192446242', 'Lorentz Pinkney', '2007 Honda Ridgeline Engine - (3.5L, VIN 1, 6th digit)\n\nDijo que llamara mas tarde si desea seguir adelante', '2025-10-27', '18:23:42', 0),
(277, 11, '3232860101', 'MELISSA - BOBS AUTOSERVICE ', 'ENG 2.0L (VIN X, 8th digit, opt LTG), FWD. VIN: 2G4GK5EXGF9297779', '2025-10-27', '18:51:43', 0),
(278, 15, '9192364654', 'DRC Auto ', 'Chevy Truck Silverado 1500 2015 Transmission - AT 4x4\n\nllamaba para concretar llamada', '2025-10-27', '19:01:01', 0),
(279, 15, '9193572189', 'Mark Oackley', '2005 Chevrolet	TRUCK 1500 Transmission AT\n\nLlamaba para conocer el status de la transmision', '2025-10-27', '19:01:46', 0),
(280, 11, '2526746811', 'VERONICA ', '1ZWFT61L5Y5644732', '2025-10-27', '19:21:53', 0),
(281, 11, '9843926383', 'UNKNOWN', 'LLAMARA CON EL VIN NUMBER ', '2025-10-27', '19:24:56', 0),
(282, 11, '9106314214', 'BRAYAN YASSOW', '2008 GMC SIERRA - ', '2025-10-27', '20:11:29', 0),
(283, 15, '9195834024', 'Knuckle Dude', 'Buscaba un \"knuckle\"', '2025-10-27', '20:22:38', 0),
(284, 7, '2527145499', 'EDWAR DUPREE', 'reembolso\n', '2025-10-27', '20:59:40', 0),
(285, 15, '2527562705', 'Meineke', 'Llamara para conocer el estado de su pieza', '2025-10-28', '13:53:33', 0),
(286, 11, '9199378113', 'JASON - WHATEY AUTOCARS', '4T1BE46KX8U731609 - 2008 TOYOTA CAMRY - 2.4L, VIN E (5th digit, 2AZFE engine, 4 cylinder, without hybrid), Federal (ULEV) - 24H026 - LLAMARA DE REGRESO', '2025-10-28', '14:01:08', 0),
(287, 15, '2527253920', 'Anadelia Santos', 'Llamaba para conocer si ya salio el driver al destino', '2025-10-28', '14:04:59', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `customer`
--

CREATE TABLE `customer` (
  `id` int(11) NOT NULL,
  `fname` varchar(64) NOT NULL,
  `lname` varchar(64) NOT NULL,
  `wapp` varchar(16) DEFAULT NULL,
  `imsg` varchar(16) DEFAULT NULL,
  `shippadd` varchar(256) DEFAULT NULL,
  `zip` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `customer`
--

INSERT INTO `customer` (`id`, `fname`, `lname`, `wapp`, `imsg`, `shippadd`, `zip`) VALUES
(1, 'CUSTOMER', '1', '0', '', '', ''),
(2, 'SHEYLA', 'HOWARD', '9192009522', '', '1401 St Patrick Dr Raleigh, NC', ' 27603'),
(3, 'COMPLETE', 'CARE AUTOMOTIVE', '9192685596', '9192685596', '4642 Hopkins Chapel RD, Zebulon', '27597'),
(6, 'TAURENCE', 'WILLIAMS', '252675300', '', '', ''),
(7, 'CHRISTOPHER', 'IMPALA', '9106338091', '', '', ''),
(8, 'GORDON', 'EXPLORER', '9196906127', '', '', ''),
(9, 'LUIS', 'F150', '9194915954', '', '', ''),
(10, 'LEONEL', 'SILVERADO', '9199042456', '', '', ''),
(11, 'KEVIN', 'SILVERADO', '2523615460', '', '', ''),
(12, 'JACK ', 'EQUINOX', '9198150178', '', '', ''),
(13, 'CATHERINE', 'MEDINA', '4722088323', '', '', ''),
(14, 'ABDALLA', 'KARAJA', '9198256593', '', '', ''),
(15, 'WILLIANS', 'GARAGES', '9105675725', '', '', ''),
(16, 'CEDRIK', 'MACK', '9197802573', '', '', ''),
(17, 'BERNARDO', 'CHAVEZ', '9192670589', '', '', ''),
(18, 'IGNACIO', 'EXPLORER', '9192670589', '', '', ''),
(19, 'DAVID', 'DODGE RAM', '9842448521', '', '', ''),
(20, 'JORGE', 'FRONTIER', '9844440562', '', '', ''),
(21, 'EDWARD', 'DUPREE', '2527145499', '', '', ''),
(22, 'DERELL', ' F150', '9193496332', '', '', ''),
(23, 'MEDINAS ', 'AUTO REPAIR', '3367470142', '', '', ''),
(24, 'ADRIAN', '4RUNNER', '2522997025', '', '', ''),
(25, 'ELI', 'ABISMAEL', '9106162393', '', '', ''),
(26, 'ANAURIS', 'MEDINA', '9197288083', '', '', ''),
(27, 'DANY', 'HULON', '9194511557', '', '', ''),
(28, 'BENTLEY', 'ESCAPE', '4345542689', '', '', ''),
(29, 'DAVID', 'SENTRA', '2526408369', '', '', ''),
(30, 'ISMAEL', 'FUSION', '9843579329', '', '', ''),
(31, 'MARCUS', 'JENKINS', '9106824280', '', '', ''),
(32, 'HIKE', 'ESCAPE', '9842688021', '', '', ''),
(33, 'TINTIN', 'RAMIREZ', '9196210412', '', '', ''),
(34, 'AMPAZIO', 'WARREN', '4347700681', '', '', ''),
(35, 'DAVID SCOTT', 'KENNEDY', '3367074544', '', '', ''),
(36, 'MARTIN', 'ENGLAND', '9198590207', '', '', ''),
(37, 'ALAN', 'CAMPOS', '9196146786', '', '', ''),
(38, 'ROBERT', 'GLADEN', '4102992281', '', '', ''),
(41, 'David', 'Auto Service', '+19194343689', '', '', ''),
(42, 'GM ', 'AUTOREPAIR\'S', '9199142487', '', '', ''),
(43, 'IGNACIO', 'FORD EXPLORER', '9192552627', '', '', ''),
(44, 'PEDRO', 'BARTOLO', '9194410207', '', '', ''),
(45, 'CALEB', 'UNKNOWN', '2522811270', '', '1621 Navaho Dr, Raleigh, NC 27609, EE. UU.', ''),
(46, 'DEVON ', 'TONKAS', '7573257195', '', '', ''),
(47, '1ST CLASS', 'AUTO SALES LLC', '9196972675', '', '914 E TRINITY AVE DURHAN NC', '27704'),
(48, 'ROBERT', 'BROWN', '9193609819', '', '2606 Shadetree Rd Hillsborough nc 27278', ''),
(49, 'SHEUNTEI ', 'MCKEW', '9194491877', '', '', ''),
(51, 'MULTISERVICE', 'LLC', '9842329590', '', '', ''),
(52, 'DAVID SCOTT ', 'KENNEDY ', '3367074544', '3367074544', '', ''),
(53, 'TINTI', 'RAMIREZ', '9196210412', '9196210412', '', ''),
(54, 'JENALIA', 'UNKNOWN', '9195483356', '', '', ''),
(55, 'ELVIN ', 'POLANCO ', '9197177691', '', '', ''),
(56, '1ST CLASS', 'AUTO SALES LLC.', '9192929581', '', '', ''),
(57, 'GUNTERS', 'AUTOMOTIVE', '9197217488', '', '', ''),
(58, 'ROSLINO', 'ZAPATA', '2522023820', '', '', ''),
(59, 'DANTE', '.', '2524143750', '', '', ''),
(60, 'MARTIN', 'AUTOMOTIVE', '3365782293', '', '2475 N Church St, Burlington, NC 27217, EE. UU.', ''),
(61, 'ORLANDO', 'SANCHEZ', '2624129270', '', '', ''),
(62, 'JOSE', ' BEIV', '9106036261', '', '', ''),
(63, 'Maikool', 'Aguilar', '9194786331', '', '', ''),
(64, 'ALAN', 'UNKNOWN ', '7272537017', '', '', ''),
(65, 'INOCENCIO', 'HERNANDEZ', '919257-7228', '', '', ''),
(66, 'Salinas', 'Unknown', '3363438679', '', '', ''),
(67, 'Mark', 'Oackley', '9193572189', '', '', ''),
(68, 'UNKNOWN', 'UNKNOWN', '2527562705', '', '', ''),
(69, 'CORENZO ', 'LOVICK', '2524121987', '', '', ''),
(70, 'Gibbon', 'Tire', '', '', '', ''),
(71, 'DARRELL', 'UNKNOWN', '6787608170', '', '', ''),
(72, 'Anadelia', 'Santos', '2527253920', '', '', ''),
(73, 'Al', 'ABC Services Center', '9197872552', '', '', ''),
(74, 'Russell', 'Dickon', '2527140205', '', '', ''),
(75, 'FM', 'AUTOSERVICES', '7045360519', '', 'Farm Pond Lane Charlotte NC', '5739'),
(76, 'Christian', 'Paz', '9109851960', '', '', ''),
(77, 'MIKE', 'UNKNOWN', '4132446404', '', '', ''),
(78, 'CALEB', 'UNKNOWN', '2522811270', '', '1621 Navaho Dr, Raleigh, NC 27609', '276099'),
(79, 'GEORGE ', 'UNKNOWN', '9108520809', '', '', ''),
(80, 'DAVID', 'LATSHA', '9187207183', '', '', ''),
(81, 'Carlos', 'Perez', '9847770489', '', '', ''),
(82, 'KAETH', 'SANDERS ', '9198890027', '', '', ''),
(83, 'Salvador', 'Unknown', '3366959118', '', '', ''),
(84, 'ADRIAN', 'DIAZ', '9193563977', '', '', ''),
(85, 'EDUARDO ', 'UNKNOWN', '3365898651', '', '', ''),
(86, 'BILLY\'S ', 'TRIPLE T MOTORS', '8436658974', '', '', ''),
(87, 'DRC', 'AUTO', '9192364654', '', '', ''),
(88, 'Tammy', 'F. Mamm', '4344701756', '', '1574 Barnesville Hwy, Wylliesburg, VA 23976, USA', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `customer_incidents`
--

CREATE TABLE `customer_incidents` (
  `id` int(11) NOT NULL,
  `id_customer` int(11) NOT NULL,
  `dateincident` datetime NOT NULL,
  `description` varchar(256) DEFAULT NULL,
  `user_init` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `customer_incidents`
--

INSERT INTO `customer_incidents` (`id`, `id_customer`, `dateincident`, `description`, `user_init`) VALUES
(1, 1, '2025-10-13 18:13:15', 'CUSTOMER DE MOISES, MOTOR FORD F150 2008. TEL: 19197958699', 10),
(2, 4, '2025-10-13 19:55:27', '2013 Dodge Truck-1500 (1994 Up). 5.7L (VIN T, 8th digit). 25H263', 12),
(3, 5, '2025-10-13 20:13:14', '2000 Chevy Tahoe. 5.3 Chevy Engine tested and RUNS GOOD. 25A106', 12);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `delivery_detail`
--

CREATE TABLE `delivery_detail` (
  `id` int(11) NOT NULL,
  `delivery_code` varchar(255) DEFAULT NULL,
  `hour_price` double DEFAULT NULL,
  `hour_quantity` double DEFAULT NULL,
  `hour_totalamount` double DEFAULT NULL,
  `delivery_day` date DEFAULT NULL,
  `initial_hour` time DEFAULT NULL,
  `final_hour` time DEFAULT NULL,
  `delivery_status` varchar(255) DEFAULT NULL,
  `receiver_person` varchar(255) DEFAULT NULL,
  `driver_name` varchar(255) DEFAULT NULL,
  `delivery_note` varchar(255) DEFAULT NULL,
  `delivery_address` varchar(255) DEFAULT NULL,
  `delivery_date` date DEFAULT NULL,
  `delivery_docpath` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `brand` varchar(128) DEFAULT NULL,
  `model` varchar(128) DEFAULT NULL,
  `year` varchar(4) DEFAULT NULL,
  `drive_type` varchar(64) DEFAULT NULL,
  `prod_type` varchar(128) DEFAULT NULL,
  `disp_liter` varchar(16) DEFAULT NULL,
  `cylinders` varchar(8) DEFAULT NULL,
  `price` double DEFAULT NULL,
  `warranty` varchar(16) DEFAULT NULL,
  `vin_nr` varchar(64) DEFAULT NULL,
  `stock_nr` varchar(64) DEFAULT NULL,
  `core` tinyint(1) DEFAULT NULL,
  `shipping` tinyint(1) DEFAULT NULL,
  `shipp_add` varchar(255) DEFAULT NULL,
  `down_pay` double DEFAULT NULL,
  `order_code` varchar(32) DEFAULT NULL,
  `archived` tinyint(1) DEFAULT 0,
  `orderDescription` varchar(255) DEFAULT NULL,
  `transmissionType` varchar(255) DEFAULT NULL,
  `core_amount` double DEFAULT NULL,
  `deliveryproof_docpath` varchar(255) DEFAULT NULL,
  `deliveryproof_date` date DEFAULT NULL,
  `ordermiles` int(11) DEFAULT NULL,
  `delivery_detail_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `orders`
--

INSERT INTO `orders` (`id`, `customer_id`, `created_at`, `updated_at`, `brand`, `model`, `year`, `drive_type`, `prod_type`, `disp_liter`, `cylinders`, `price`, `warranty`, `vin_nr`, `stock_nr`, `core`, `shipping`, `shipp_add`, `down_pay`, `order_code`, `archived`, `orderDescription`, `transmissionType`, `core_amount`, `deliveryproof_docpath`, `deliveryproof_date`, `ordermiles`, `delivery_detail_id`) VALUES
(1, 2, '2025-10-13 15:48:05', '2025-10-20 16:07:48', 'FORD', 'Fusion', '2017', '', 'Engine', '1.5', '', 1900, '90 days', '', '24I003', 0, 1, 'Raleigh, 1401 St Patrick Dr Raleigh, NC', 200, '251013-9522306', 0, 'ENG gasoline, 1.5L (VIN D, 8th digit, turbo)', '', 150, NULL, NULL, NULL, NULL),
(2, 3, '2025-10-13 15:57:51', '2025-10-17 14:43:58', 'KIA', 'Optima', '2017', '', 'Engine', '2.4', '', 1900, '90 days', '', '24H023', 1, 0, '', 200, '251013-5596449', 0, 'ENG 2.4L (VIN 3, 8th digit)', '', NULL, NULL, '2025-10-21', NULL, NULL),
(4, 42, '2025-10-14 13:45:55', '2025-10-14 15:37:59', 'JEEP', 'COMPASS', '2012', '', 'Engine', '2.4', '', 1000, '60 days', '', '', 1, 0, '', 200, '251014-2487441', 0, 'ENG 2.4L (VIN B, 8th digit), oil cooler (opt NHA)', '', NULL, NULL, '2025-10-17', NULL, NULL),
(5, 9, '2025-09-16 03:07:09', '2025-10-16 03:05:23', 'FORD', 'F150', '1998', '', 'Engine', '4.2', '', 1000, '', '', '25F155', 1, 0, '', 200, '250916-5954897', 0, 'ENG 4.2L (VIN 2, 8th digit)', '', NULL, NULL, NULL, NULL, NULL),
(6, 10, '2025-09-19 03:10:55', '2025-10-15 03:18:34', 'CHEVROLET', 'Silverado', '2001', '', 'Transmission', '', '', 800, '60 days', '', '24D109', 1, 0, '', 200, '250919-2456478', 0, 'AT, (5.3L), 4x4', 'AT', NULL, NULL, '2025-09-25', NULL, NULL),
(7, 11, '2025-09-19 03:13:32', '2025-10-15 03:18:17', 'CHEVROLET', 'Silverado', '2004', '', 'Transmission', '', '', 800, '', '', '24F009', 1, 0, '', 200, '250919-5460302', 0, 'AT, 4.8L, 4x2', 'AT', NULL, NULL, NULL, NULL, NULL),
(8, 12, '2025-09-19 03:17:37', '2025-10-15 03:17:37', 'CHEVROLET', 'Equinox', '2012', '', 'Transmission', '', '', 300, '30 days', '', '24D101', 1, 0, '', 200, '250919-0178697', 0, 'AT, 6 SPEED, FWD, OPT MH2', 'AT', NULL, NULL, NULL, NULL, NULL),
(9, 14, '2025-09-23 03:21:59', '2025-10-15 03:21:59', 'FORD', 'F150', '2004', '', 'Engine', '5.4', '', 1500, '', '', '24AA003', 1, 0, '', 200, '250923-6593364', 0, 'ENG, 5.4 NEW STYLE, 3V,', '', NULL, NULL, NULL, NULL, NULL),
(10, 15, '2025-09-23 03:46:18', '2025-10-21 18:31:53', 'BUICK', 'ENCLAVE', '2014', '', 'Transmission', '', '', 1300, '60 days', '', '24I001', 1, 0, '', 200, '250923-5725211', 0, 'AT FWD', 'AT', NULL, NULL, '2025-10-21', NULL, NULL),
(11, 16, '2025-10-15 03:54:57', '2025-10-17 04:52:31', 'CHEVROLET', 'Traverse', '2015', '', NULL, '', '', 1800, NULL, '', '24M024', 1, 0, '', 200, '251015-2573832', 1, '(OJO) AT AWD - ESPERAR A QUE LLAME, CREO QUE YA SE LE HIZO REEMBOLSO \n', 'AT', NULL, NULL, NULL, NULL, NULL),
(12, 43, '2025-09-25 03:59:35', '2025-10-15 03:59:35', 'FORD', 'EXPLORER', '2008', '', 'Transmission', '4.0', '6', 1000, '60 days', '', '24M005', 1, 0, '', 200, '250925-2627569', 0, 'AT, 6 cylinder (4.0L), (5R55S), 4x2', 'AT', NULL, NULL, NULL, NULL, NULL),
(13, 21, '2025-09-26 04:03:44', '2025-10-18 00:21:37', 'FORD', 'F150', '2013', '4X4', 'Transmission', '6.0', '', 700, '60 days', '', '24M023', 0, 0, '', 200, '250926-5499085', 0, 'AT, (6 speed, 6R80), 5.0L, 4x4', 'AT', NULL, NULL, NULL, NULL, NULL),
(14, 22, '2025-09-29 04:13:28', '2025-10-15 04:13:28', 'FORD', 'F150', '2011', '', 'Engine', '3.5', '', 3500, '90 days', '', '24F034', 1, 0, '', 200, '250929-6332319', 0, '3.5L (turbo), (VIN T, 8th digit)', '', NULL, NULL, '2025-10-17', NULL, NULL),
(15, 24, '2025-09-29 04:20:53', '2025-10-15 04:20:53', 'TOYOTA', '4RUNNER', '1996', '', 'Engine', '3.4', '6', 1000, '60 days', '', '', 0, 0, '', 200, '250929-7025052', 0, 'ENG 6 CILINDROS 3.4', '', NULL, NULL, NULL, NULL, NULL),
(16, 44, '2025-10-15 13:50:14', '2025-10-15 14:49:07', 'DODGE', 'RAM 1500', '2013', '', 'Engine', '5.7', '', 2500, '90 days', '', '25H263', 0, 0, '', 200, '251015-0207638', 0, 'ENG 5.7L (VIN T, 8th digit) - VA A PAGAR EL CORE', '', NULL, NULL, '2025-10-18', NULL, NULL),
(17, 37, '2025-10-10 14:11:29', '2025-10-16 03:04:43', 'CHEVROLET', 'SILVERADO 1500 ', '2003', '', 'Engine', '4.3', '', 900, '60 days', '', '25H199', 0, 0, '', 200, '251010-6786012', 0, 'ENG 4.3L, VIN X (8th digit)', '', NULL, NULL, NULL, NULL, NULL),
(18, 45, '2025-10-15 15:35:56', '2025-10-15 16:26:03', 'HYUNDAI', 'Elantra', '2013', '', 'Transmission', '1.8', '', 400, '30 days', '', '24D055', 1, 1, '1621 Navaho Dr, Raleigh, NC 27609, EE. UU.', 200, '251015-1270120', 0, 'AT, (1.8L), w/o automatic engine stop and start; Sdn', 'AT', NULL, NULL, NULL, NULL, NULL),
(19, 46, '2025-10-15 16:26:32', '2025-10-15 16:26:32', 'DODGE RAM ', '1500', '2013', '', 'Engine', '5.7', '', 2500, '90 days', '', '25H263', 1, 0, '', 200, '251015-7195447', 0, 'ENG 5.7L (VIN T, 8th digit)', '', NULL, NULL, NULL, NULL, NULL),
(20, 47, '2025-10-15 16:42:28', '2025-10-18 15:39:52', 'FORD', 'F-150 RAPTOR', '2013', '', 'Engine', '6.2', '', 3500, '90 days', '8', '24F036', 1, 1, '914 E TRINITY AVE DURHAN NC 27704', 200, '251015-2675625', 0, 'ENG 6.2L, VIN 6, 8th digit)', '', NULL, NULL, '2025-10-18', NULL, NULL),
(21, 48, '2025-10-15 20:01:47', '2025-10-20 21:24:22', 'CHEVROLET', 'SILVERADO 1500 ', '2000', '', 'Engine', '5.3', '', 1100, '60 days', '', '25A106', 1, 1, '2606 Shadetree Rd Hillsborough nc 27278', 200, '251015-9819141', 0, 'ENG 5.3L (VIN T, 8th digit, 8-323)', '', NULL, NULL, '2025-10-21', NULL, NULL),
(22, 26, '2025-10-01 14:38:50', '2025-10-16 14:38:50', 'CHEVROLET', 'SILVERADO 1500', '1999', '4X4', 'Transmission', '5.3', '', 800, '60 days', '', '24D109', 1, 0, '', 200, '251001-8083249', 0, '', 'AT', NULL, NULL, NULL, NULL, NULL),
(23, 49, '2025-10-16 16:05:16', '2025-10-16 20:06:58', 'FORD', 'Fusion', '2013', '', 'Transmission', '2.0', '', 1000, '60 days', '9', '25B106', 0, 0, '', 200, '251016-1877911', 0, 'T, 2.0L, VIN 9 (8th digit, turbo), FWD', 'AT', NULL, NULL, NULL, NULL, NULL),
(24, 45, '2025-10-16 16:55:08', '2025-10-18 04:28:05', 'HYUNDAI', 'Genesis', '2009', '', 'Transmission', '3.8', '', 250, '60 days', '', '24D122', 0, 1, '1621 Navaho Dr, Raleigh, NC 27609, EE.UU', 200, '251016-1270101', 0, 'AT, Sdn, 3.8L, from 6/20/08 - VA JUNTO CON LA TRANSMISSION DEL ELANTRA - CAPITAL AUTO RENTALS', 'AT', 150, NULL, NULL, NULL, NULL),
(25, 51, '2025-10-16 17:52:11', '2025-10-16 17:52:11', 'HYUNDAI', 'Sonata', '2016', '', 'Engine', '2.4', '', 1900, '90 days', '5NPE24AF3GH378319', '24H023', 1, 0, '', 200, '251016-9590487', 0, 'ENG 2.4L (VIN 3, 8th digit)', '', NULL, NULL, '2025-10-21', NULL, NULL),
(26, 54, '2025-10-16 20:48:22', '2025-10-16 20:48:22', 'CHEVROLET', 'SUB URBAN 1500', '2012', '4X4', 'Transmission', '', '', 1150, '60 days', '', '25F274', 1, 0, '', 200, '251016-3356838', 0, 'AT, 4x4 - 1150$\n', 'AT', NULL, NULL, NULL, NULL, NULL),
(27, 55, '2025-10-16 21:18:38', '2025-10-20 18:26:49', 'TOYOTA', 'CAMRY', '2009', '', 'Engine', '2.4', '', 1250, '60 days', '', '24D117', 0, 0, '', 200, '251016-7691239', 0, '2.4L, VIN B (5th digit, 2AZFXE engine, 4 cylinder, hybrid), gasoline', '', 150, NULL, '2025-10-20', NULL, NULL),
(28, 56, '2025-10-17 15:46:03', '2025-10-18 15:40:07', 'CHEVROLET', 'VAN EXPRESS 1500', '2012', '', 'Engine', '4.3', '', 800, '60 days', 'X', '25F145', 0, 1, '914 E TRINITY AVE DURHAN NC 27704', 200, '251017-9581660', 0, 'ENG 4.3, VIN X, 8TH DIGITH - VA JUNTO A LA F150 RAPTOR ', '', 150, NULL, '2025-10-18', NULL, NULL),
(29, 57, '2025-10-17 16:08:01', '2025-10-17 16:08:01', 'FORD', 'FUSION', '2014', 'FWD', 'Transmission', '', '', 1000, '60 days', '9', '25B106', 1, 0, '', 200, '251017-7488644', 0, 'AT, 2.0, VIN 9, FWD', 'AT', NULL, NULL, '2025-10-21', NULL, NULL),
(30, 58, '2025-10-17 18:37:51', '2025-10-17 18:41:26', 'CHEVROLET', 'AVALANCHE - 1500', '2003', '4X4', 'Transmission', '', '', 950, '60 days', '', '24M007', 1, 0, '', 200, '251017-3820247', 0, 'TRA - AT, 4.8L, 4x4', 'AT', NULL, NULL, '2025-10-25', NULL, NULL),
(31, 59, '2025-10-17 19:26:29', '2025-10-18 21:32:52', 'FORD', 'F150', '2007', '4X2', 'Transmission', '', '', 900, '60 days', '', '24F031', 1, 0, '', 200, '251017-3750300', 0, 'AT, 8-280 (4.6L), (4R75E), 4x2', 'AT', NULL, NULL, NULL, NULL, NULL),
(32, 60, '2025-10-07 19:50:06', '2025-10-21 16:11:21', 'CHEVY', 'SUBURBAN 1500', '2000', '', 'Engine', '5.3', '', 1100, '60 days', 'T', '25A106', 1, 1, '2475 N Church St, Burlington, NC 27217, EE. UU.', 200, '251007-2293984', 0, 'ENG (5.3L, VIN T, 8th digit)', '', NULL, NULL, '2025-10-22', NULL, NULL),
(33, 61, '2025-09-26 20:35:16', '2025-10-18 20:35:16', 'FORD', 'F-150', '1998', '', 'Engine', '4.2', '', 1000, '60 days', '', '25F155', 1, 0, '', 200, '260925-270581', 0, 'ENG 4.2L (VIN 2, 8th digit)', '', NULL, NULL, NULL, NULL, NULL),
(34, 62, '2025-09-03 20:38:25', '2025-10-28 01:24:15', 'FORD', 'SPORTRACK ', '2004', '2WD', 'Engine', '4.0', '', 900, '60 days', '', '25F161', 1, 0, '', 200, '030925-261522', 0, 'ENG 4.0, 2WD', '', NULL, NULL, NULL, NULL, NULL),
(35, 63, '2025-10-20 15:57:20', '2025-10-21 19:21:47', 'GMC', 'Sierra Denali 1500', '2011', '', 'Transmission', '', '', 1400, '60 days', '1GKS2MEF0BR251997', '24M106X', 1, 0, '', 200, '201025-331988', 0, 'AT, 5.3L, 4x4', 'AT', NULL, NULL, '2025-10-21', NULL, NULL),
(36, 64, '2025-10-20 18:11:33', '2025-10-20 18:12:47', 'FORD', 'F150', '2012', '4X4', 'Transmission', '', '', 950, '60 days', '', '24F038', 0, 0, '', 200, '201025-017747', 0, 'RECLAMO - EL SEÑOR DICE QUE LE DIERON LA TRANSMISION EQUIVOCADA - 3.5L - PAGO EN LA YARDA - FORD F150 - 2012 ', 'AT', 150, NULL, NULL, NULL, NULL),
(37, 65, '2025-10-20 18:50:02', '2025-10-27 21:08:43', 'DODGE', 'JOURNEY', '2015', '', 'Engine', '2.4', '', 1350, '60 days', '3C4PDCAB3FT637688', '24H024', 1, 1, '826 east trinity avenue, 27704', 200, '201025-228915', 0, 'ENG 2.4L (VIN B, 8th digit) 4 speed transmission - VIN: 3C4PDCAB3FT637688 - ACTUALIZACION: LA SEÑORA DICE QUE ESTA BATALLANDO CON EL MOTOR PARA QUE ENTRE EN EL CARRO POR QUE AL PARECER ERA 6 VELOCIDADES \n', '', NULL, NULL, '2025-10-24', NULL, NULL),
(38, 66, '2025-10-20 18:57:54', '2025-10-20 18:57:54', 'Ford', 'F-150', '2006', '', 'Transmission', '', '', 700, '60 days', '', '', 1, 0, '', 200, '201025-679621', 0, 'Compro la transmision personalmente con el Sr Jose, dice que llamo la semana pasada para ver si cuadraban un arreglo con la transmision, que no jala y hace un ruido', 'AT', NULL, NULL, NULL, NULL, NULL),
(39, 67, '2025-10-20 20:30:37', '2025-10-20 20:33:52', 'Chevrolet', 'TRUCK 1500', '2005', '4X2', 'Transmission', '', '', 800, '60 days', '', '24F009', 1, 0, '', 200, '201025-189655', 0, 'AT, 4,8L, 4x2', 'AT', NULL, NULL, NULL, 78910, NULL),
(41, 69, '2025-10-21 16:25:14', '2025-10-22 01:00:52', 'CHEVY', 'BLAZER', '1998', '', 'Engine', '4.3', '', 650, '60 days', '', '24M072', 1, 0, '', 200, '211025-987496', 0, 'ENG (4.3L, 6-262, VIN W, 8th digit)', '', NULL, NULL, NULL, NULL, NULL),
(42, 70, '2025-10-21 16:41:12', '2025-10-21 16:41:12', 'Acura', 'RSX', '2003', '', 'Transmission', '', '', 400, '30 days', '', '24D029', 1, 0, '', 200, '211025-238', 0, '2003 Acura RSX Transmission - AT, Base', 'AT', NULL, NULL, NULL, NULL, NULL),
(43, 71, '2025-10-21 18:33:57', '2025-10-21 18:33:57', 'CHEVY ', 'TAHOE', '2012', '', 'Transmission', '', '', 1150, '60 days', '', '25F274', 1, 0, '', 200, '211025-170162', 0, 'AT, 4x4', 'AT', NULL, NULL, '2025-10-21', NULL, NULL),
(44, 72, '2025-10-22 15:30:01', '2025-10-22 15:30:01', 'GMC', 'SIERRA 1500', '2002', '4X2', 'Transmission', '', '', 750, '60 days', '', '25F181', 0, 0, '', 200, '221025-920110', 0, 'Cambiaron su transmision por primera vez, y tenia restos de metal y aceite quemado, la segunda vez le dieron una transmision con un \"convertidor pequeño\"', 'AT', 150, NULL, NULL, NULL, NULL),
(45, 73, '2025-10-22 19:09:15', '2025-10-22 19:52:08', 'HONDA', 'CRV', '1998', '', 'Transmission', '', '', 600, '60 days', '', '', 0, 0, '', 200, '221025-552485', 0, 'Pago en cheque. Quiere saber si tenemos otra disponinle o si podemos reembolsarle. Fue enviada a Raleigh, NC, Triangle Drive, 27617, 5820. Compro hace dos meses', 'AT', 150, NULL, NULL, NULL, NULL),
(46, 74, '2025-10-22 20:52:57', '2025-10-22 20:52:57', 'Chevy', 'Malibu', '2015', '', 'Engine', '2.0', '', 1400, '60 days', 'X', '25F252', 1, 0, '', 200, '221025-205345', 0, '2015 Chevy Malibu Engine - 2.0L (VIN X, 8th digit, opt LTG)', '', NULL, NULL, NULL, NULL, NULL),
(47, 75, '2025-10-23 15:44:27', '2025-10-23 15:44:27', 'Chevy', 'S10 Truck', '1999', '', 'Engine', '2.2', '', 900, '60 days', '', '24D091', 1, 1, '5739 Farm Pond Lane Charlotte NC', 200, '231025-966', 0, '1999 Chevy S10 Truck - FM AutoService, Charlotte, Farm Pound. ENG 2.2L (4-134, VIN 4, 8th digit).', '', NULL, NULL, NULL, NULL, NULL),
(48, 76, '2025-10-23 17:59:30', '2025-10-23 17:59:30', 'Scion', 'tC', '2007', '', 'Engine', '2.4', '', 1100, '60 days', '', '24M103', 1, 0, '', 200, '231025-960652', 0, '2007 Scion tC Engine - 2.4L, VIN E, 5th digit, 2AZFE', '', NULL, NULL, NULL, NULL, NULL),
(49, 77, '2025-10-24 14:02:17', '2025-10-24 19:25:23', 'CHEVROLET', 'IMPALA', '2011', '', 'Transmission', '', '', 700, '60 days', '', '24D063', 1, 0, '', 200, '241025-404824', 0, 'CHEVY IMPALA - 2011 - AT, 3.5L Plus Core', 'AT', NULL, NULL, NULL, NULL, NULL),
(50, 79, '2025-10-24 15:33:10', '2025-10-24 15:33:10', 'CHEVROLET', 'MALIBU', '2020', '', 'Transmission', '', '', 1200, '60 days', '', '24D020', 1, 0, '', 200, '241025-809838', 0, 'CHEVY MALIBU 2020 - TRA 1.5L (CVT, opt MRG)', 'AT', NULL, '62300', NULL, NULL, NULL),
(51, 80, '2025-10-24 17:24:32', '2025-10-24 17:24:32', 'CADILLAC', 'ESCALADE', '2004', 'AWD', 'Transmission', '', '', 750, '60 days', '', '25G032', 0, 0, '', 200, '241025-183247', 0, 'AT, 6.0L (AWD)', 'AT', 150, '116501', NULL, NULL, NULL),
(52, 81, '2025-10-24 20:58:50', '2025-10-24 20:58:50', 'Dodge', 'Caravan', '2010', '', 'Transmission', '', '', 500, '30 days', '', '24I022', 1, 0, '', 200, '241025-489680', 0, '2010 Dodge Caravan Transmission - AT, 3.3L (4 speed)', 'AT', NULL, '102000', NULL, NULL, NULL),
(53, 82, '2025-10-25 14:32:16', '2025-10-25 14:32:16', 'DODGE TRUCK', '2500', '2015', '4X4', 'Transmission', '', '', 3500, '90 days', '', '24F060', 1, 0, '', 200, '251025-027251', 1, 'DODGE TRUCK-2500 - AT, 4x4, 6.7L (68RFE)', 'AT', NULL, '97000', NULL, NULL, NULL),
(54, 83, '2025-10-25 17:43:45', '2025-10-25 22:33:46', 'Acura', 'TL', '2006', '4X2', 'Transmission', '', '', 900, '60 days', '', '24D038', 1, 0, '', 200, '251025-118663', 0, '2006 Acura TL Transmission - AT, (3.2L) Plus Core\n', 'AT', NULL, '81230', NULL, NULL, NULL),
(55, 84, '2025-09-12 20:25:32', '2025-10-25 20:25:32', 'LINCOLN', 'NAVIGATOR', '2010', '4X4', 'Transmission', '', '', 500, '30 days', '', '24D048', 1, 0, '', 200, '120925-977266', 0, 'TRA AT, (6 speed with overdrive), 4x4, ID AL1P-7000-BA. Plus core', 'AT', NULL, NULL, '2025-09-24', NULL, NULL),
(56, 25, '2025-09-30 21:05:12', '2025-10-25 21:05:12', 'CHEVY', 'SILVERADO', '2002', '4X4', 'Transmission', '', '', 800, '60 days', '', '24D109', 1, 0, '', 200, '300925-393072', 0, 'LLAMO SU PAPA PIDIO TRANSMISION, LUEGO LLAMO EL HIJO DIJO Q ERA MOTOR, AL FINAL ERA TRANSMISION', 'AT', NULL, '108.000', '2025-10-25', NULL, NULL),
(57, 85, '2025-10-27 13:27:31', '2025-10-27 13:27:31', 'FORD', 'RANGER ', '2006', '', 'Engine', '4.0', '', 950, '60 days', 'E', '25F162', 1, 0, '', 200, '271025-651199', 0, 'ENG - 4.0L (VIN E, 8th digit, SOHC, 6-245) -  VIN E ', '', NULL, '91500', NULL, NULL, NULL),
(58, 86, '2025-10-27 15:15:05', '2025-10-27 23:19:39', 'CHEVY ', 'VAN EXPRESS 2500', '2013', '', 'Engine', '6.0', '', 1500, '60 days', '1GAZG1FG2D1182418', '25A116', 0, 0, '', 200, '271025-974596', 0, 'ENG - 6.0L, VIN G (8th digit, opt L96), (gasoline), Regular Van', '', 150, '134927', NULL, 134927, NULL),
(59, 87, '2025-10-27 19:13:47', '2025-10-27 19:13:47', 'Chevy Truck', 'Silverado 1500', '2015', '4X4', 'Transmission', '', '', 1700, '90 days', '3GCUKREC3FG417202', '25F279', 1, 0, '', 200, '271025-654336', 0, '2015  Chevy Truck-Silverado 1500 Transmission AT, 4x4', 'AT', NULL, '117100', NULL, NULL, NULL),
(60, 88, '2025-10-28 14:22:06', '2025-10-28 14:22:06', 'Ford', 'F150', '2005', '4X4', 'Transmission', '', '', 1400, '60 days', '1FTPW14565FA81440', '24F027', 0, 1, '1574 Barnesville Hwy, Wylliesburg, VA 23976, USA', 200, '281025-756678', 0, '2005  Ford Truck-F150 Transmission - AT, 8-330 (5.4L), (4R75W), 4x4', 'AT', 150, '81256', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pay_method`
--

CREATE TABLE `pay_method` (
  `id` int(11) NOT NULL,
  `type` varchar(128) NOT NULL,
  `ccname` varchar(255) DEFAULT NULL,
  `ccnumber` varchar(255) DEFAULT NULL,
  `ccexpdate` varchar(255) DEFAULT NULL,
  `cccvc` varchar(255) DEFAULT NULL,
  `cczip` varchar(255) DEFAULT NULL,
  `refpay` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `order_id` int(11) NOT NULL,
  `doc_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pay_method`
--

INSERT INTO `pay_method` (`id`, `type`, `ccname`, `ccnumber`, `ccexpdate`, `cccvc`, `cczip`, `refpay`, `status`, `order_id`, `doc_path`) VALUES
(1, 'Verify Credit Card Pay 💳', '5001', '5379861018625001', '0328', '101', '27705', '01339Z', 1, 1, 'radar/payment_receipts/2025/10/13/1-1760370752604-251013-306.pdf'),
(2, 'Verify Credit Card Pay 💳', '0035', '4327390105550035', '0728', '659', '27597', '067448', 1, 2, 'radar/payment_receipts/2025/10/13/2-1760371329998-251013-5596449.pdf'),
(4, 'Verify Credit Card Pay 💳', '0020', '4031630946440020', '0330', '801', '27604', '121779', 1, 4, 'radar/payment_receipts/2025/10/14/4-1760449696583-251014-2487441.pdf'),
(5, 'Verify Credit Card Pay 💳', '', '5312570065351318', '0130', '016', '27278', '', 0, 5, NULL),
(6, 'Verify Credit Card Pay 💳', '', '4400663874053955', '1029', '295', '27704', '', 0, 6, NULL),
(7, 'Verify Credit Card Pay 💳', '', '4334770051001037', '0328', '051', '28504', '', 0, 7, NULL),
(8, 'Verify Credit Card Pay 💳', '', '4661880086067391', '0328', '065', '28716', NULL, 0, 8, NULL),
(9, 'Verify Credit Card Pay 💳', '', '5586680946748621', '1125', '854', '27616', NULL, 0, 9, NULL),
(10, 'Verify Credit Card Pay 💳', '4824', '4741664005004824', '0326', '031', '28385', '', 0, 10, NULL),
(11, 'Verify Credit Card Pay 💳', '4772', '4741664004784772', '0828', '692', '27610', '', 0, 11, NULL),
(12, 'Verify CashApp Payment 💰', '', '', '', NULL, '', NULL, 0, 12, NULL),
(13, 'Verify Credit Card Pay 💳', 'EDWARD DUPREE', '4130400100671313', '0929', '763', '28513', '', 0, 13, NULL),
(14, 'Verify In-Person Pay 👤', '', '', '', NULL, '', NULL, 0, 14, NULL),
(15, 'Verify Credit Card Pay 💳', '', '5586680723175436', '0728', '460', '27707', '027023', 1, 15, 'radar/payment_receipts/2025/10/27/15-1761585349674-250929-7025052.pdf'),
(16, 'Verify Credit Card Pay 💳', '', '4737034083390725', '1029', '853', '27509', '024414', 1, 16, 'radar/payment_receipts/2025/10/15/16-1760539691476-251015-0207638.pdf'),
(17, 'Verify Credit Card Pay 💳', '', '4741664006383813', '0529', '404', '27501', '', 0, 17, NULL),
(18, 'Verify Credit Card Pay 💳', '4713', '5586930040764713', '0427', '873', '27518', '01558E', 1, 18, 'radar/payment_receipts/2025/10/15/18-1760545641029-251015-1270120.pdf'),
(19, 'Verify Credit Card Pay 💳', 'DEVON ', '4741875009766016', '0727', '869', '23666', '022214', 1, 19, 'radar/payment_receipts/2025/10/15/19-1760545686603-251015-7195447.pdf'),
(20, 'Verify Credit Card Pay 💳', '1ST CLASS AUTO SALES LLC', '4741664006174835', '0329', '751', '27703', '078848', 1, 20, 'radar/payment_receipts/2025/10/15/20-1760546729708-251015-2675625.pdf'),
(21, 'Verify Credit Card Pay 💳', 'ROBERT BROWN ', '4327390113388121', '1026', '821', '27278', '299173', 1, 21, 'radar/payment_receipts/2025/10/15/21-1760559908710-251015-9819141.pdf'),
(22, 'Verify Credit Card Pay 💳', '', '4327390106236113', '0825', '997', '27545', NULL, 0, 22, NULL),
(23, 'Verify Credit Card Pay 💳', 'MCKEW', '4163952185790863', '0827', '240', '27539', '90863', 1, 23, 'radar/payment_receipts/2025/10/16/23-1760648432811-251016-1877911.pdf'),
(24, 'Verify CashApp Payment 💰', '', '', '', '', '', 'Caleb', 1, 24, 'radar/payment_receipts/2025/10/16/24-1760648248988-251016-1270101.png'),
(25, 'Verify Credit Card Pay 💳', 'MULTISERVICE LLC. ', '379255063471000', '0930', NULL, '27703', '209494', 1, 25, 'radar/payment_receipts/2025/10/16/25-1760648012853-251016-9590487.pdf'),
(26, 'Verify Credit Card Pay 💳', '', '4031630100924769', '0229', '798', '27559', '277971', 1, 26, 'radar/payment_receipts/2025/10/16/26-1760648049065-251016-3356838.pdf'),
(27, 'Verify Credit Card Pay 💳', 'ELVIN POLANCO', '4466133901876399', '0929', '474', '27217', '071313', 1, 27, 'radar/payment_receipts/2025/10/16/27-1760650198943-251016-7691239.pdf'),
(28, 'Verify Credit Card Pay 💳', '1ST CLASS AUTO SALES LLC ', '4607300240347511', '0329', '341', '27704', '413464', 1, 28, 'radar/payment_receipts/2025/10/17/28-1760716069377-251017-9581660.pdf'),
(29, 'Verify Credit Card Pay 💳', 'GUNTERS AUTOMOTIVE ', '4912390030279867', '0130', '059', '27330', '008645', 1, 29, 'radar/payment_receipts/2025/10/17/29-1760717798547-251017-7488644.pdf'),
(30, 'Verify Zelle Payment 💰', '', '', '', '', '', 'WFCT0ZDC53FB', 1, 30, 'radar/payment_receipts/2025/10/17/30-1760726654012-251017-3820247.jpg'),
(31, 'Verify In-Person Pay 👤', '', '', '', '', '', '', 0, 31, NULL),
(32, 'Verify Credit Card Pay 💳', 'MARTIN AUTOMOTIVE', '5348570003210731', '0927', '561', '27217', '162215', 1, 32, 'radar/payment_receipts/2025/10/17/32-1760730634672-251017-2293984.pdf'),
(33, 'Verify Credit Card Pay 💳', 'ORLANDO SANCHEZ', '4648730000396392', '0625', '376', '28269', NULL, 0, 33, NULL),
(34, 'Verify CashApp Payment 💰', '', '', '', '', '', '1235565', 1, 34, NULL),
(35, 'Verify Zelle Payment 💰', '', '', '', '', '', 'WFCT0ZDMMCZQ', 1, 35, 'radar/payment_receipts/2025/10/20/35-1760976067531-201025-331988.jpeg'),
(36, 'Verify In-Person Pay 👤', '', '', '', '', '', '', 0, 36, NULL),
(37, 'Verify Zelle Payment 💰', '', '', '', '', '', 'BACatit84fm9', 1, 37, 'radar/payment_receipts/2025/10/20/37-1760986867455-201025-228915.jpeg'),
(38, 'Verify In-Person Pay 👤', '', '', '', NULL, '', NULL, 0, 38, NULL),
(39, 'Verify Credit Card Pay 💳', 'Mark Oackley', '4403934631260895', '1028', '542', '27278', '909886', 1, 39, 'radar/payment_receipts/2025/10/20/39-1760992342606-201025-189655.pdf'),
(41, 'Verify In-Person Pay 👤', '', '', '', '', '', '', 0, 41, NULL),
(42, 'Verify Credit Card Pay 💳', 'Gibbon Tire', '4036230110072868', '0827', '568', '28269', '083794', 1, 42, 'radar/payment_receipts/2025/10/21/42-1761080914857-211025-238.pdf'),
(43, 'Verify Credit Card Pay 💳', 'DERRELL', '4482617528723620', '0525', '159', '29936', NULL, 0, 43, NULL),
(44, 'Verify Credit Card Pay 💳', 'Anadelia Santos', '4737034074689754', '1128', '137', '28557', NULL, 0, 44, NULL),
(45, 'Verify In-Person Pay 👤', '', '', '', '', '', '', 0, 45, NULL),
(46, 'Verify Credit Card Pay 💳', 'Russel Dickon', '5424181594745551', '0827', '580', '27837', '86118P', 1, 46, 'radar/payment_receipts/2025/10/22/46-1761166963639-221025-205345.pdf'),
(47, 'Verify Credit Card Pay 💳', 'FM AutoServices', '5474151808453135', '0429', '970', '28212', '03738Q', 1, 47, 'radar/payment_receipts/2025/10/23/47-1761238242457-231025-966.pdf'),
(48, 'Verify Credit Card Pay 💳', 'Christian Paz', '4737034066548661', '1128', '541', '28339', '065308', 1, 48, 'radar/payment_receipts/2025/10/23/48-1761246437409-231025-960652.pdf'),
(49, 'Verify Credit Card Pay 💳', 'MIKE', '4070200001915829', '0828', '961', '28447', '458548', 1, 49, 'radar/payment_receipts/2025/10/24/49-1761314819537-241025-404824.pdf'),
(50, 'Verify Credit Card Pay 💳', 'GEORGE ', '4327390113048980', '0926', '493', '28360', '906328', 1, 50, 'radar/payment_receipts/2025/10/24/50-1761320839453-241025-809838.pdf'),
(51, 'Verify Credit Card Pay 💳', 'LATSHA ACY ', '4037630150273661', '0429', '282', '28314', '023146', 1, 51, 'radar/payment_receipts/2025/10/24/51-1761333874818-241025-183247.pdf'),
(52, 'Verify CashApp Payment 💰', '', '', '', NULL, '', 'D-G3236LLZ', 1, 52, 'radar/payment_receipts/2025/10/24/52-1761339639029-241025-489680.jpeg'),
(53, 'Verify Credit Card Pay 💳', 'KAETH SANDERS ', '5178059382243906', '0926', '452', '27610', '51764Z', 1, 53, 'radar/payment_receipts/2025/10/25/53-1761404427906-251025-027251.pdf'),
(54, 'Verify Credit Card Pay 💳', 'Salvador', 'U2FsdGVkX19ww0+HojFYb3WmYr9GmISXEHGcn3etHNRTZ8q1RYCIg/LovvQUAiBG', 'U2FsdGVkX1/3lQX59F/e0mWIcFNDIm/E2pxC/2QkNQQ=', 'U2FsdGVkX18869SYFmfbrjIgUM08Q+H3i38Fsjq/Bhg=', 'U2FsdGVkX18besyzX3dKkvm1ilWoxp0uSkco6Wyt7zY=', '', 0, 54, NULL),
(55, 'Verify Zelle Payment 💰', '', '', '', NULL, '', NULL, 0, 55, NULL),
(56, 'Verify Credit Card Pay 💳', 'ELI ABISMAEL', '4737034065636608', '0727', '282', '28344', '36608', 1, 56, NULL),
(57, 'Verify Credit Card Pay 💳', 'EDUARDO', 'U2FsdGVkX19fQZX0kIqhGhrAVGreT41JxFLCe3STaQFf8Ocf7DUa7Mo5zn+2el34', 'U2FsdGVkX19hhwndEilO31Xa4Q6O4nN95208ZBgMKGw=', 'U2FsdGVkX18fZcCCRyXo4wFGc54u1ySKGNo9pe6/Sds=', 'U2FsdGVkX1+/xJ0WVIzpA5Gbcm75EmkqeXvk+g/Qjxw=', '027023', 1, 57, 'radar/payment_receipts/2025/10/27/57-1761585373960-271025-651199.pdf'),
(58, 'Verify Credit Card Pay 💳', 'BILLY THREADS', '************5353', '****', '****', '******', '00058G', 1, 58, 'radar/payment_receipts/2025/10/27/58-1761593792388-271025-974596.pdf'),
(59, 'Verify Credit Card Pay 💳', 'DRC AUTO', 'U2FsdGVkX1+oSwOiVUhgbiEp8tnqQmKnB2iWfPMzhMf4m9m0N3Yjj2CdGBidk+wS', 'U2FsdGVkX19iEP1VaSavTeHokfAm7nHjGolI7kWp5j0=', 'U2FsdGVkX180lA7QnFqYv/NRRKWz3/ra7/q/vVrfIdQ=', 'U2FsdGVkX18Z6X7aiaK5dbsi8zxctS9jJyh37JGXR4w=', '02761Q', 1, 59, 'radar/payment_receipts/2025/10/27/59-1761592448958-271025-654336.pdf'),
(60, 'Verify Credit Card Pay 💳', 'Tammy F. Mamm', 'U2FsdGVkX1/fmbY8tJdbzlXvn9EPmx2iee1JKgUTxXJQETHJTRtRsvx1Vi6GZuyC', 'U2FsdGVkX1/4jdebT2axoMRl6PUE8X3b+mFc+TjyAxA=', 'U2FsdGVkX1/3DMH/Y+2y/SmmJ3vYz/nEoDtfBirj8Ek=', 'U2FsdGVkX19QC1bJuWlxYJvzFpVWvlhyqIo7vXaWMOs=', '000298', 1, 60, 'radar/payment_receipts/2025/10/28/60-1761661606078-281025-756678.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `status_orders`
--

CREATE TABLE `status_orders` (
  `id` int(11) NOT NULL,
  `datetime` datetime DEFAULT NULL,
  `status` varchar(128) DEFAULT NULL,
  `description` varchar(256) DEFAULT NULL,
  `user_init` int(11) DEFAULT NULL,
  `id_order_stat` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `status_orders`
--

INSERT INTO `status_orders` (`id`, `datetime`, `status`, `description`, `user_init`, `id_order_stat`) VALUES
(1, '2025-10-13 15:48:05', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 1),
(2, '2025-10-13 15:52:32', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 1),
(3, '2025-10-13 15:57:51', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 2),
(4, '2025-10-13 16:02:10', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 2),
(6, '2025-10-14 13:45:55', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 4),
(7, '2025-10-14 13:48:16', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 4),
(8, '2025-10-15 02:30:15', 'Ready for Pickup 📦', '', 7, 4),
(9, '2025-10-15 02:39:43', 'Ready for Pickup 📦', '', 7, 2),
(10, '2025-10-15 02:40:01', 'Ready for Pickup 📦', '', 7, 1),
(11, '2025-10-15 03:07:09', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 7, 5),
(12, '2025-10-15 03:07:19', 'Paid ✅', '', 7, 5),
(13, '2025-10-15 03:07:24', 'Ready for Pickup 📦', '', 7, 5),
(14, '2025-10-15 03:10:55', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 7, 6),
(15, '2025-10-15 03:11:22', 'Paid ✅', '', 7, 6),
(16, '2025-10-15 03:11:26', 'Ready for Pickup 📦', '', 7, 6),
(17, '2025-10-15 03:13:32', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 7, 7),
(18, '2025-10-15 03:13:55', 'Paid ✅', '', 7, 7),
(19, '2025-10-15 03:14:01', 'Ready for Pickup 📦', '', 7, 7),
(20, '2025-10-15 03:17:37', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 7, 8),
(21, '2025-10-15 03:17:43', 'Paid ✅', '', 7, 8),
(22, '2025-10-15 03:17:49', 'Ready for Pickup 📦', '', 7, 8),
(23, '2025-10-15 03:21:59', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 7, 9),
(24, '2025-10-15 03:22:10', 'Paid ✅', '', 7, 9),
(25, '2025-10-15 03:22:16', 'Ready for Pickup 📦', '', 7, 9),
(26, '2025-10-15 03:46:18', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 7, 10),
(27, '2025-10-15 03:46:24', 'Paid ✅', '', 7, 10),
(28, '2025-10-15 03:46:29', 'Ready for Pickup 📦', '', 7, 10),
(29, '2025-10-15 03:54:57', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 7, 11),
(30, '2025-10-15 03:55:06', 'Paid ✅', '', 7, 11),
(31, '2025-10-15 03:55:12', 'Ready for Pickup 📦', '', 7, 11),
(32, '2025-10-15 03:59:35', 'Verify CashApp Payment 💰', 'Verify CashApp Payment', 7, 12),
(33, '2025-10-15 03:59:42', 'Paid ✅', '', 7, 12),
(34, '2025-10-15 03:59:49', 'Ready for Pickup 📦', '', 7, 12),
(35, '2025-10-15 04:03:44', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 7, 13),
(36, '2025-10-15 04:03:53', 'Paid ✅', '', 7, 13),
(37, '2025-10-15 04:03:58', 'Ready for Pickup 📦', '', 7, 13),
(38, '2025-10-15 04:13:28', 'Verify In-Person Pay 👤', 'Verify In-Person Payment', 7, 14),
(39, '2025-10-15 04:13:34', 'Paid ✅', '', 7, 14),
(40, '2025-10-15 04:13:41', 'Ready for Pickup 📦', '', 7, 14),
(41, '2025-10-15 04:20:53', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 7, 15),
(42, '2025-10-15 04:21:02', 'Paid ✅', '', 7, 15),
(43, '2025-10-15 04:21:17', 'Pending 🕒', '', 7, 15),
(44, '2025-10-15 13:50:14', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 16),
(45, '2025-10-15 14:11:29', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 17),
(46, '2025-10-15 14:43:05', 'Paid ✅', '', 7, 16),
(47, '2025-10-15 14:44:07', 'Paid ✅', '', 7, 17),
(48, '2025-10-15 14:44:23', 'Ready for Pickup 📦', '', 7, 17),
(49, '2025-10-15 14:48:11', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 16),
(50, '2025-10-15 14:50:50', 'Refunded 💸', '', 7, 11),
(51, '2025-10-15 15:35:56', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 18),
(52, '2025-10-15 16:26:32', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 19),
(53, '2025-10-15 16:27:21', 'Paid ✅', 'Verify Credit Card Pay 💳', 1, 18),
(54, '2025-10-15 16:28:06', 'Paid ✅', 'Verify Credit Card Pay 💳', 1, 19),
(55, '2025-10-15 16:42:28', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 20),
(56, '2025-10-15 16:45:29', 'Paid ✅', 'Verify Credit Card Pay 💳', 1, 20),
(57, '2025-10-15 20:01:47', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 21),
(58, '2025-10-15 20:25:08', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 21),
(59, '2025-10-15 21:21:18', 'Ready for Pickup 📦', '', 7, 16),
(60, '2025-10-15 21:21:40', 'Pending 🕒', '', 7, 18),
(61, '2025-10-15 21:22:11', 'Pending 🕒', '', 7, 19),
(62, '2025-10-15 21:24:29', 'Preparing Item 🫳🏼', '', 7, 20),
(63, '2025-10-15 21:25:21', 'Ready for Pickup 📦', '', 7, 21),
(64, '2025-10-16 00:01:27', 'Preparing Item 🫳🏼', '', 9, 19),
(65, '2025-10-16 14:38:50', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 22),
(66, '2025-10-16 16:05:16', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 23),
(67, '2025-10-16 16:55:08', 'Verify CashApp Payment 💰', 'Verify CashApp Payment', 11, 24),
(68, '2025-10-16 17:52:11', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 25),
(69, '2025-10-16 20:48:22', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 26),
(70, '2025-10-16 20:53:33', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 25),
(71, '2025-10-16 20:54:09', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 26),
(72, '2025-10-16 20:57:29', 'Paid ✅', 'Verify CashApp Payment 💰', 7, 24),
(73, '2025-10-16 21:00:33', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 23),
(74, '2025-10-16 21:01:35', 'Paid ✅', '', 7, 23),
(75, '2025-10-16 21:04:07', 'Paid ✅', '', 7, 24),
(76, '2025-10-16 21:04:19', 'Paid ✅', '', 7, 25),
(77, '2025-10-16 21:04:29', 'Paid ✅', '', 7, 26),
(78, '2025-10-16 21:18:38', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 27),
(79, '2025-10-16 21:29:59', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 27),
(80, '2025-10-16 21:30:09', 'Paid ✅', '', 7, 27),
(81, '2025-10-16 21:30:59', 'Paid ✅', '', 7, 22),
(82, '2025-10-17 02:31:36', 'Preparing Item 🫳🏼', '', 7, 23),
(83, '2025-10-17 02:32:56', 'Ready for Pickup 📦', '', 7, 25),
(84, '2025-10-17 02:33:39', 'Preparing Item 🫳🏼', 'Preguntar si ya esta lista', 7, 26),
(85, '2025-10-17 02:34:19', 'Ready for Pickup 📦', '', 7, 27),
(86, '2025-10-17 15:46:03', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 15, 28),
(87, '2025-10-17 15:47:49', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 28),
(89, '2025-10-17 15:48:20', 'Paid ✅', '', 7, 28),
(90, '2025-10-17 16:06:11', 'Preparing Item 🫳🏼', '', 7, 28),
(91, '2025-10-17 16:06:30', 'Preparing Item 🫳🏼', '', 7, 24),
(92, '2025-10-17 16:08:01', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 7, 29),
(93, '2025-10-17 16:16:38', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 29),
(94, '2025-10-17 18:37:51', 'Verify Zelle Payment 💰', 'Verify Zelle Payment', 11, 30),
(95, '2025-10-17 18:38:07', 'Verify Zelle Payment 💰', 'TRA - AT, 4.8L, 4x4 - AVALANCHE 1500', 11, 30),
(96, '2025-10-17 18:44:14', 'Paid ✅', 'Verify Zelle Payment 💰', 7, 30),
(97, '2025-10-17 18:44:24', 'Paid ✅', '', 7, 30),
(98, '2025-10-17 19:26:29', 'Verify In-Person Pay 👤', 'Verify In-Person Payment', 11, 31),
(99, '2025-10-17 19:28:29', 'Paid ✅', '', 7, 31),
(100, '2025-10-17 19:36:16', 'Paid ✅', '', 7, 29),
(101, '2025-10-17 19:50:06', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 32),
(102, '2025-10-17 19:50:34', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 32),
(105, '2025-10-17 19:50:56', 'Paid ✅', '', 7, 32),
(106, '2025-10-17 19:51:00', 'Pending 🕒', '', 7, 32),
(107, '2025-10-17 19:57:01', 'Claim Filed 📝', 'ESPERAR AL LUNES A VER QUE LE DICE SU CLIENTE\n', 7, 32),
(108, '2025-10-17 21:26:05', 'Ready for Pickup 📦', '', 9, 29),
(109, '2025-10-17 21:28:20', 'Ready for Pickup 📦', '', 9, 30),
(110, '2025-10-17 21:28:53', 'Preparing Item 🫳🏼', '', 9, 31),
(111, '2025-10-18 00:07:43', 'Picked Up 🚗', '', 9, 14),
(112, '2025-10-18 00:17:22', 'Ready for Pickup 📦', '', 9, 22),
(113, '2025-10-18 00:17:47', 'Picked Up 🚗', '', 9, 4),
(114, '2025-10-18 00:18:33', 'Preparing Item 🫳🏼', '', 9, 15),
(115, '2025-10-18 15:11:12', 'Claim Filed 📝', 'Pide Reembolso, nos tardamos mucho en ubicarsela', 7, 13),
(116, '2025-10-18 15:13:15', 'Picked Up 🚗', 'Entrego el pago a Roberto, pago el core, cuando lleve el core devolver el dinero del core.', 7, 16),
(117, '2025-10-18 20:35:16', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 33),
(118, '2025-10-18 20:38:25', 'Verify CashApp Payment 💰', 'Verify CashApp Payment', 11, 34),
(119, '2025-10-18 21:22:10', 'Shipped 🚚', '', 7, 28),
(120, '2025-10-18 21:22:40', 'Shipped 🚚', '', 7, 20),
(121, '2025-10-18 21:24:56', 'Ready for Pickup 📦', '', 7, 23),
(122, '2025-10-18 21:35:14', 'Paid ✅', '', 7, 33),
(123, '2025-10-18 21:35:20', 'Ready for Pickup 📦', '', 7, 33),
(124, '2025-10-18 21:35:46', 'Paid ✅', 'Verify CashApp Payment 💰', 7, 34),
(125, '2025-10-18 21:35:51', 'Ready for Pickup 📦', '', 7, 34),
(126, '2025-10-20 15:12:30', 'Preparing Item 🫳🏼', '', 7, 32),
(127, '2025-10-20 15:12:38', 'Preparing Item 🫳🏼', 'AT, (6 speed, 6R80), 5.0L, 4x4', 7, 13),
(128, '2025-10-20 15:57:20', 'Verify Zelle Payment 💰', 'Verify Zelle Payment', 15, 35),
(129, '2025-10-20 16:01:07', 'Paid ✅', 'Verify Zelle Payment 💰', 7, 35),
(130, '2025-10-20 18:05:57', 'Claim Filed 📝', 'Se le llamo, se le consulto antes de enviar todo, al hacer el envio y llegar al sitio, no estaba, no quiso pagar y pidio reembolso\n', 7, 1),
(131, '2025-10-20 18:11:33', 'Verify In-Person Pay 👤', 'Verify In-Person Payment', 15, 36),
(132, '2025-10-20 18:11:45', 'Claim Filed 📝', '', 7, 36),
(133, '2025-10-20 18:11:53', 'Claim Filed 📝', 'RECLAMO - EL SEÑOR DICE QUE LE DIERON LA TRANSMISION EQUIVOCADA - 3.5L - PAGO EN LA YARDA - FORD F150 - 2012', 7, 36),
(134, '2025-10-20 18:46:04', 'Picked Up 🚗', '', 7, 27),
(135, '2025-10-20 18:50:02', 'Verify Zelle Payment 💰', 'Verify Zelle Payment', 11, 37),
(136, '2025-10-20 18:57:54', 'Verify In-Person Pay 👤', 'Verify In-Person Payment', 15, 38),
(137, '2025-10-20 18:59:05', 'Claim Filed 📝', 'La transmision suena y se tranca\n', 7, 38),
(138, '2025-10-20 19:01:07', 'Paid ✅', 'Verify Zelle Payment 💰', 7, 37),
(139, '2025-10-20 19:04:05', 'Ready for Pickup 📦', '', 7, 32),
(140, '2025-10-20 20:30:37', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 15, 39),
(141, '2025-10-20 20:32:22', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 39),
(142, '2025-10-21 01:39:51', 'Pending 🕒', 'Preguntar Mañana', 7, 39),
(143, '2025-10-21 01:40:09', 'Pending 🕒', 'Preguntar Mañana', 7, 37),
(144, '2025-10-21 01:40:39', 'Ready for Pickup 📦', '', 7, 35),
(145, '2025-10-21 01:42:24', 'Ready for Pickup 📦', '', 7, 35),
(146, '2025-10-21 01:42:36', 'Ready for Pickup 📦', '', 7, 31),
(147, '2025-10-21 01:43:27', 'Pending 🕒', 'BUSCAR EN SUBASTA', 7, 24),
(148, '2025-10-21 01:48:50', 'Ready for Pickup 📦', 'QUE VAYA DESPUES DE LAS 3\n', 7, 15),
(150, '2025-10-21 16:25:14', 'Verify In-Person Pay 👤', 'Verify In-Person Payment', 11, 41),
(151, '2025-10-21 16:41:12', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 15, 42),
(152, '2025-10-21 18:33:57', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 43),
(153, '2025-10-21 19:23:40', 'Picked Up 🚗', '', 7, 43),
(154, '2025-10-21 19:24:28', 'Pending 🕒', '', 7, 41),
(155, '2025-10-21 21:08:35', 'Paid ✅', 'Verify Credit Card Pay 💳', 1, 42),
(156, '2025-10-21 21:25:37', 'Claim Filed 📝', 'Llamaba para conocer el estado de su pedido, pago en yarda.', 7, 41),
(157, '2025-10-21 21:53:23', 'Picked Up 🚗', '', 7, 10),
(158, '2025-10-22 01:44:55', 'Ready for Pickup 📦', '', 9, 41),
(159, '2025-10-22 01:46:01', 'Preparing Item 🫳🏼', '', 9, 38),
(160, '2025-10-22 01:47:46', 'Ready for Pickup 📦', '', 9, 26),
(161, '2025-10-22 01:51:21', 'Picked Up 🚗', '', 9, 35),
(162, '2025-10-22 01:52:06', 'Picked Up 🚗', '', 9, 25),
(163, '2025-10-22 01:52:24', 'Picked Up 🚗', '', 9, 29),
(164, '2025-10-22 01:52:30', 'Picked Up 🚗', '', 9, 29),
(165, '2025-10-22 01:56:10', 'Picked Up 🚗', '', 9, 2),
(166, '2025-10-22 01:57:08', 'Picked Up 🚗', '', 9, 21),
(167, '2025-10-22 15:30:01', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 15, 44),
(168, '2025-10-22 15:30:15', 'Claim Filed 📝', '', 7, 44),
(169, '2025-10-22 15:30:51', 'Claim Filed 📝', 'DICE QUE EL CONVERTIDOR ES MAS PEQUEÑO, LLAMO VARIAS VECES\n', 7, 44),
(170, '2025-10-22 19:09:15', 'Verify In-Person Pay 👤', 'Verify In-Person Payment', 15, 45),
(171, '2025-10-22 19:09:45', 'Claim Filed 📝', '', 7, 45),
(172, '2025-10-22 19:09:54', 'Claim Filed 📝', 'Pago en cheque. Quiere saber si tenemos otra disponinle o si podemos reembolsarle. Fue enviada a Raleigh, NC, Triangle Drive, 27617, 5820. Compro hace dos meses', 7, 45),
(173, '2025-10-22 19:10:33', 'Claim Filed 📝', 'DICE QUE EL MOTOR ESTA ROTO Y BOTA ACEITE', 7, 25),
(174, '2025-10-22 20:12:36', 'Shipped 🚚', '', 7, 32),
(175, '2025-10-22 20:13:12', 'Picked Up 🚗', '', 7, 32),
(176, '2025-10-22 20:13:18', 'Shipped 🚚', '', 7, 32),
(177, '2025-10-22 20:52:57', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 15, 46),
(178, '2025-10-22 21:02:43', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 46),
(179, '2025-10-23 01:33:09', 'Refunded 💸', '', 7, 45),
(180, '2025-10-23 01:33:27', 'Claim Filed 📝', 'Preguntar la direccion', 7, 44),
(181, '2025-10-23 01:36:27', 'Ready for Pickup 📦', 'LLAMAR Y PEDIR FOTO DE LA TRANSMISION QUE LE DIERON EQUIVOCADA, AT, 8-280 (4.6L), (4R75E), 4x2', 7, 31),
(182, '2025-10-23 01:36:33', 'Claim Filed 📝', 'AT, 8-280 (4.6L), (4R75E), 4x2', 7, 31),
(183, '2025-10-23 01:36:55', 'Claim Filed 📝', 'LLAMAR Y PEDIRLE FOTO DE LA TRANSMISION QUE SE LE ENTREGO, AT, 8-280 (4.6L), (4R75E), 4x2', 7, 31),
(184, '2025-10-23 01:38:13', 'Claim Filed 📝', 'SI LO PUEDE SOLDAR LE HACEMOS DESCUENTO, SINO QUE LO TRAIGA COMPLETO PARA CAMBIARLO', 7, 25),
(185, '2025-10-23 14:12:00', 'Claim Filed 📝', 'Actualizacion me proporciono la direccion:\n\n1200 N 20th St #23 Morehead City\n\nCambiaron su transmision por primera vez, y tenia restos de metal y aceite quemado, la segunda vez le dieron una transmision con un \"convertidor pequeño\"', 15, 44),
(186, '2025-10-23 15:44:27', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 47),
(187, '2025-10-23 16:50:42', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 47),
(188, '2025-10-23 17:59:30', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 15, 48),
(189, '2025-10-23 19:07:17', 'Paid ✅', 'Verify Credit Card Pay 💳', 1, 48),
(190, '2025-10-24 02:04:26', 'Ready for Pickup 📦', '', 7, 47),
(191, '2025-10-24 02:04:48', 'Ready for Pickup 📦', '', 7, 48),
(192, '2025-10-24 14:02:17', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 49),
(193, '2025-10-24 14:06:59', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 49),
(194, '2025-10-24 14:07:18', 'Preparing Item 🫳🏼', 'VERIFICAR ESTATUS', 7, 49),
(195, '2025-10-24 15:33:10', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 50),
(196, '2025-10-24 15:47:19', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 50),
(197, '2025-10-24 17:05:09', 'Preparing Item 🫳🏼', '', 9, 50),
(198, '2025-10-24 17:05:24', 'Preparing Item 🫳🏼', '', 9, 46),
(199, '2025-10-24 17:24:32', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 51),
(200, '2025-10-24 19:24:35', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 51),
(201, '2025-10-24 20:58:50', 'Verify CashApp Payment 💰', 'Verify CashApp Payment', 11, 52),
(202, '2025-10-24 21:00:39', 'Paid ✅', 'Verify CashApp Payment 💰', 1, 52),
(203, '2025-10-25 14:32:16', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 53),
(204, '2025-10-25 15:00:28', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 53),
(205, '2025-10-25 17:43:45', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 15, 54),
(206, '2025-10-25 20:25:32', 'Verify Zelle Payment 💰', 'Verify Zelle Payment', 11, 55),
(207, '2025-10-25 20:25:41', 'Claim Filed 📝', 'TRA AT, (6 speed with overdrive), 4x4, ID AL1P-7000-BA. Plus core', 11, 55),
(208, '2025-10-25 20:25:58', 'Claim Filed 📝', 'TRA AT, (6 speed with overdrive), 4x4, ID AL1P-7000-BA. Plus core - TIEMBLA CUANDO ANDA Y NO HACE LOS CAMBIOS BIEN', 11, 55),
(209, '2025-10-25 21:05:12', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 7, 56),
(210, '2025-10-25 21:05:50', 'Ready for Pickup 📦', '', 7, 56),
(211, '2025-10-25 21:06:04', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 56),
(212, '2025-10-25 21:06:13', 'Picked Up 🚗', '', 7, 56),
(213, '2025-10-27 13:27:31', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 57),
(214, '2025-10-27 15:15:05', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 11, 58),
(215, '2025-10-27 16:34:17', 'Claim Filed 📝', 'TRANSMISION PATINANDO, SLIPPING (sic), recogio hace una semana - 16 de octubre - VIN: 1GCEK19T8XE252238', 11, 22),
(216, '2025-10-27 17:15:49', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 15),
(217, '2025-10-27 17:16:14', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 57),
(218, '2025-10-27 19:13:47', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 15, 59),
(219, '2025-10-27 19:14:09', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 59),
(220, '2025-10-27 19:36:32', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 58),
(221, '2025-10-27 20:52:31', 'Picked Up 🚗', 'TRA - AT, 4.8L, 4x4', 7, 30),
(222, '2025-10-27 20:57:40', 'Picked Up 🚗', 'AT, (5.3L), 4x4', 7, 6),
(223, '2025-10-27 21:06:07', 'Picked Up 🚗', 'ENG 2.4L (VIN B, 8th digit) 4 speed transmission - VIN: 3C4PDCAB3FT637688\n', 7, 37),
(224, '2025-10-27 21:18:18', 'Claim Filed 📝', 'AT, 4x4 - 1150$ - SE LE LLAMO PARA VER SI RECOGIO PERO NO RESPONDIO, SE LE DEJO UN MENSAJE\n', 7, 26),
(225, '2025-10-27 21:18:39', 'Claim Filed 📝', 'ENG 2.4L (VIN B, 8th digit) 4 speed transmission - VIN: 3C4PDCAB3FT637688 - ACTUALIZACION: LA SEÑORA DICE QUE ESTA BATALLANDO CON EL MOTOR PARA QUE ENTRE EN EL CARRO POR QUE AL PARECER ERA 6 VELOCIDADES \n', 7, 37),
(226, '2025-10-27 21:20:25', 'Picked Up 🚗', 'AT, 4x4 - 1150$\n', 7, 26),
(227, '2025-10-27 21:21:06', 'Picked Up 🚗', 'AT, 4x4 - 1150$\n', 7, 26),
(228, '2025-10-27 21:21:45', 'Claim Filed 📝', 'ENG (4.3L, 6-262, VIN W, 8th digit) - SE LE LLAMO PARA VER SI RECOGIO PERO NO RESPONDIO, SE LE DEJO MENSAJE', 7, 41),
(229, '2025-10-27 21:21:45', 'Claim Filed 📝', 'ENG (4.3L, 6-262, VIN W, 8th digit) - SE LE LLAMO PARA VER SI RECOGIO PERO NO RESPONDIO, SE LE DEJO MENSAJE', 7, 41),
(230, '2025-10-27 21:22:45', 'Claim Filed 📝', 'AT, (6 speed, 6R80), 5.0L, 4x4 - REALIZAR REEMBOLSO DEL DEPOSITO - 1913 ULTIMOS 4 DE LA TARJETA', 7, 13),
(231, '2025-10-27 21:23:14', 'Claim Filed 📝', 'ENG (5.3L, VIN T, 8th digit) - LE ENTREGARON UN MOTOR 2007 EN LUGAR DEL 2000, QUIERE CAMBIO', 7, 32),
(232, '2025-10-27 21:25:30', 'Ready for Pickup 📦', 'AT, 4.8L, 4x2 - SE LE LLAMO PARA VER SI RECOGIO PERO NO RESPONDIO', 7, 7),
(233, '2025-10-27 21:25:40', 'Claim Filed 📝', 'AT, 4.8L, 4x2', 7, 7),
(234, '2025-10-27 21:25:53', 'Claim Filed 📝', 'AT, 4.8L, 4x2 - SE LE LLAMO PARA VER SI RECOGIO PERO NO RESPONDIO\n', 7, 7),
(235, '2025-10-27 21:29:55', 'Picked Up 🚗', 'ENG 4.0, 2WD', 7, 34),
(236, '2025-10-27 21:30:39', 'Claim Filed 📝', 'ENG 4.0, 2WD - JOSE BEIV YA RECOGIO COMO HACE UN MES', 7, 34),
(237, '2025-10-28 01:13:26', 'Claim Filed 📝', 'Acercar a: 1200 N 20th St #23 Morehead City.\nCambiaron su transmision por primera vez, y tenia restos de metal y aceite quemado, la segunda vez le dieron una transmision con un \"convertidor pequeño\"', 7, 44),
(238, '2025-10-28 01:17:14', 'Claim Filed 📝', 'Hacerle el pago del descuento de 200$, zelle: 9842329590, Natalia Betancour', 7, 25),
(239, '2025-10-28 01:19:23', 'Ready for Pickup 📦', '', 7, 41),
(240, '2025-10-28 01:19:34', 'Ready for Pickup 📦', '', 7, 41),
(241, '2025-10-28 01:20:09', 'Picked Up 🚗', '', 7, 36),
(242, '2025-10-28 01:21:02', 'Claim Filed 📝', 'SE LE LLAMO PARA PEDIRLE FOTO DE LA TRANSMISION - QUE SE LE ENTREGO, AT, 8-280 (4.6L), (4R75E), 4x2', 7, 31),
(243, '2025-10-28 01:22:00', 'Ready for Pickup 📦', '', 7, 1),
(244, '2025-10-28 01:22:28', 'Pending 🕒', '', 7, 13),
(245, '2025-10-28 01:25:19', 'Pending 🕒', '', 7, 34),
(246, '2025-10-28 02:00:42', 'Claim Filed 📝', 'SE LE LLAMO PARA PEDIRLE FOTO DE LA TRANSMISION - QUE SE LE ENTREGO, AT, 8-280 (4.6L), (4R75E), 4x2', 7, 31),
(247, '2025-10-28 14:22:06', 'Verify Credit Card Pay 💳', 'Verify Credit Card Payment', 15, 60),
(248, '2025-10-28 14:26:46', 'Paid ✅', 'Verify Credit Card Pay 💳', 7, 60);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(64) NOT NULL,
  `pass` varchar(128) NOT NULL,
  `fname` varchar(128) NOT NULL,
  `lname` varchar(128) NOT NULL,
  `telws` varchar(16) DEFAULT NULL,
  `telimsg` varchar(16) DEFAULT NULL,
  `role` varchar(64) NOT NULL,
  `theme` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `email`, `pass`, `fname`, `lname`, `telws`, `telimsg`, `role`, `theme`) VALUES
(1, 'joseaugustosotogarcia@gmail.com', '$2b$10$Wxdq8Y1O1jyivNAzbHPuYeS4waPyAolyHa0VWod9V84bYWOz4E54G', 'Jose', 'Soto', '4126487258', '', '1', 0),
(7, 'douglasvillalobos4@gmail.com', '$2b$10$Q8XzQYuuB06y2/Bpk4qGcu6rJicf..mjesgHW5vblA3n7Bb4AyJGy', 'Douglas', 'Villalobos', '4127307933', '+584127307933', '1', 0),
(9, 'admin@rsy.com', '$2b$10$giINEjc2pMdlrq7NJA7GnucbSIbkXnz3lWF2RdLiFhMlJ4PeSKNmq', 'Jose', 'Rodriguez', '9194407853', '', '3', 0),
(10, 'operator@rsy.com', '$2b$10$u2qRJugo97B42xcXVLRnuOqXAOFq4dTdWcUs.ibk8ZM8OERR1TrAK', 'Operator', '1', '', '', '2', 0),
(11, 'favioandradel2001@gmail.com', '$2b$10$cBcXOuvzodwg1K3pwP5ARO7YRjHg7ssm90fN4Z8VXa2fNZ2Fo8BY6', 'Favio', 'Andrade', '4121213270', '', '2', 1),
(12, 'rossell.autosalvageyard@gmail.com', '$2b$10$BT9e8H8WQyKK3zhAyLyF4e2OMzmjoDkGNBJAdPa1MBF7Cr9PkbXgi', 'Moises', 'Rossell', '4122803311', '', '2', 0),
(13, 'maglianyilucia07@gmail.com', '$2b$10$f9.T7p5cH8RKa52d1CXBtefNpV20u57V1iahBloEH7i00x.Pu1EVm', 'Maglianyi', 'Muñoz', '4129922850', '', '2', 0),
(14, 'marco.polo.insignares@gmail.com', '$2b$10$rPphK3411yDeozS4u84PLeaA2BsaFe/yzPAEwFoj4fFo2iLSK9kFe', 'Marco', 'Insignares', '4246897600', '', '2', 0),
(15, 'machadodarrel@gmail.com', '$2b$10$TBzwF0/98yb59CnW9jXJzu0al2yNI76xQP3FrrPCEq4W3Ry6a4lty', 'Darrel', 'Machado', '4246919217', '', '2', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `wheelzy_inter`
--

CREATE TABLE `wheelzy_inter` (
  `id` int(11) NOT NULL,
  `id_order_w` varchar(255) DEFAULT NULL,
  `id_wheelzy_w` varchar(255) NOT NULL,
  `seller_name_w` varchar(255) NOT NULL,
  `seller_phone_w` varchar(255) NOT NULL,
  `seller_address_w` varchar(255) NOT NULL,
  `vin_number_w` varchar(64) NOT NULL,
  `make_w` varchar(255) NOT NULL,
  `year_w` year(4) NOT NULL,
  `model_w` varchar(255) NOT NULL,
  `total_pay_w` double NOT NULL,
  `driver_license_name_w` varchar(255) NOT NULL,
  `assignment_day_w` date NOT NULL,
  `pickup_day_w` date NOT NULL,
  `pickup_time_w` time NOT NULL,
  `note_w` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `call_register`
--
ALTER TABLE `call_register`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idUser` (`idUser`);

--
-- Indices de la tabla `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `customer_incidents`
--
ALTER TABLE `customer_incidents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_init` (`user_init`),
  ADD KEY `id_customer` (`id_customer`);

--
-- Indices de la tabla `delivery_detail`
--
ALTER TABLE `delivery_detail`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_orders_customer` (`customer_id`),
  ADD KEY `delivery_detail_id` (`delivery_detail_id`);

--
-- Indices de la tabla `pay_method`
--
ALTER TABLE `pay_method`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indices de la tabla `status_orders`
--
ALTER TABLE `status_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_init` (`user_init`),
  ADD KEY `id_order_stat` (`id_order_stat`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `wheelzy_inter`
--
ALTER TABLE `wheelzy_inter`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `call_register`
--
ALTER TABLE `call_register`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=288;

--
-- AUTO_INCREMENT de la tabla `customer`
--
ALTER TABLE `customer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=89;

--
-- AUTO_INCREMENT de la tabla `customer_incidents`
--
ALTER TABLE `customer_incidents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `delivery_detail`
--
ALTER TABLE `delivery_detail`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT de la tabla `pay_method`
--
ALTER TABLE `pay_method`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT de la tabla `status_orders`
--
ALTER TABLE `status_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=249;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `wheelzy_inter`
--
ALTER TABLE `wheelzy_inter`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `call_register`
--
ALTER TABLE `call_register`
  ADD CONSTRAINT `call_register_ibfk_1` FOREIGN KEY (`idUser`) REFERENCES `users` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
