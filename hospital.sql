-- HospitalDB: DDL as given in the tutorial. The data is INVENTED to trigger edge cases.
CREATE TABLE IComp (CompID CHAR(6) PRIMARY KEY, CompName VARCHAR(45), CompStreet VARCHAR(30), CompCity VARCHAR(20), CompState CHAR(3), CompPostcode CHAR(4), CompPhone VARCHAR(20), CompRep VARCHAR(45));
CREATE TABLE Patient (PatID CHAR(10) PRIMARY KEY, PatFName VARCHAR(45), PatLName VARCHAR(45), PatGender CHAR(1), PatDOB DATE, PatStreet VARCHAR(30), PatCity VARCHAR(20), PatState CHAR(3), PatPostcode CHAR(4), PatPhone VARCHAR(20), PatRDate DATE, CompID CHAR(6) NOT NULL REFERENCES IComp);
CREATE TABLE Staff (StaID CHAR(4) PRIMARY KEY, StaFName VARCHAR(45), StaLName VARCHAR(45), StaStreet VARCHAR(30), StaCity VARCHAR(20), StaState CHAR(3), StaPostcode VARCHAR(10), StaGender CHAR(1), StaPhone CHAR(20), StaDOB CHAR(10), StaSScale CHAR(2), StaCSalary NUMERIC(8), StaJType CHAR(10), StaSDate DATE, StaType CHAR(1) NOT NULL);
CREATE TABLE Doctor (DocID CHAR(4) PRIMARY KEY REFERENCES Staff(StaID), DocPager CHAR(4), DocSpecialty VARCHAR(45));
CREATE TABLE Nurse (NurID CHAR(4) PRIMARY KEY REFERENCES Staff(StaID), NurPosition VARCHAR(10));
CREATE TABLE Ward (WardNo CHAR(3) PRIMARY KEY, WardName VARCHAR(45), WardLoc VARCHAR(10), WardExt CHAR(4), WardCap NUMERIC(3));
CREATE TABLE Ward2014 (WardNo CHAR(3) PRIMARY KEY, WardName VARCHAR(45), WardLoc VARCHAR(10), WardExt CHAR(4), WardCap NUMERIC(3));
CREATE TABLE Drug (DrugNo CHAR(8) PRIMARY KEY, DrugName VARCHAR(45), DrugDesc VARCHAR(100), DrugDosg VARCHAR(100), DrugMethod VARCHAR(100), DrugPrice NUMERIC(6,2));
CREATE TABLE MCharges (MiscNo CHAR(4) PRIMARY KEY, MiscDesc VARCHAR(100), MiscPrice NUMERIC(6,2));
CREATE TABLE PatMChart (PatCID CHAR(6) NOT NULL, PatAdmDate DATE, PatDisDate DATE, PatSymp VARCHAR(100), PatDiag VARCHAR(100), PatID CHAR(10) NOT NULL REFERENCES Patient, WardNo CHAR(3) NOT NULL REFERENCES Ward, NurID CHAR(4) NOT NULL REFERENCES Nurse, DocID CHAR(4) NOT NULL REFERENCES Doctor, PRIMARY KEY (PatCID, PatID));
CREATE TABLE Bill (BillNo CHAR(5), BillDate DATE, PatCID CHAR(6), PatID CHAR(10), PRIMARY KEY (BillNo, PatCID, PatID), FOREIGN KEY (PatCID, PatID) REFERENCES PatMChart);
CREATE TABLE NurseWard (StartDate DATE, Shift CHAR(5), EndDate DATE, WardNo CHAR(3) REFERENCES Ward, NurID CHAR(4) REFERENCES Nurse, PRIMARY KEY (StartDate, WardNo, NurID));
CREATE TABLE PrescribedDrug (DrugAmt NUMERIC(2), UnitPDay NUMERIC(2), SDate DATE, EDate DATE, DrugNo CHAR(8) REFERENCES Drug, PatCID CHAR(6), PatID CHAR(10), PRIMARY KEY (DrugNo, PatCID, PatID), FOREIGN KEY (PatCID, PatID) REFERENCES PatMChart);
CREATE TABLE MiscItemsUsed (MiscAmt NUMERIC(2), MiscNo CHAR(4) REFERENCES MCharges, PatCID CHAR(6), PatID CHAR(10), PRIMARY KEY (MiscNo, PatCID, PatID), FOREIGN KEY (PatCID, PatID) REFERENCES PatMChart);

INSERT INTO IComp VALUES
('IC0001','Medibank','1 King St','Sydney','NSW','2000','0290001111','Alice Wong'),
('IC0002','Bupa','2 George St','Sydney','NSW','2000','0290002222','Ben Cole'),
('IC0003','HCF','3 Bay Rd','Melbourne','VIC','3000','0390003333','Cara Diaz'),
('IC0004','NIB','4 Hunter St','Newcastle','NSW','2300','0249004444','Dan Evans'),
('IC0005','AHM','5 Ann St','Brisbane','QLD','4000',NULL,'Eve Fox');

INSERT INTO Patient VALUES
('P000000001','John','Smith','M','1950-03-12','1 A St','Sydney','NSW','2000','0400000001','2026-01-10','IC0001'),
('P000000002','Mary','Jones','F','1988-07-01','2 B St','Parramatta','NSW','2150','0400000002','2026-02-15','IC0001'),
('P000000003','Peter','Brown','M','2001-11-23','3 C St','Melbourne','VIC','3000',NULL,'2026-03-01','IC0002'),
('P000000004','Linda','Smith','F','1975-05-30','4 D St','Sydney','NSW','2000','0400000004','2026-03-20','IC0003'),
('P000000005','Kevin','Nguyen','M','1999-09-09','5 E St','Newcastle','NSW','2300','0400000005','2026-04-05','IC0001'),
('P000000006','Sarah','Lee','F','2015-12-01','6 F St','Geelong','VIC','3220','0400000006','2026-05-11','IC0002'),
('P000000007','Tom','Wilson','M','1962-02-28','7 G St','Sydney','NSW','2000',NULL,'2026-06-30','IC0004'),
('P000000008','Anna','Taylor','F','1993-08-17','8 H St','Brisbane','QLD','4000','0400000008','2026-07-07','IC0003'),
('P000000009','Mark','Adams','M','1980-01-05','9 I St','Sydney','NSW','2000','0400000009','2026-09-01','IC0002'),
('P000000010','Julie','White','F','1958-10-10','10 J St','Perth','WA','6000','0400000010','2026-10-12','IC0004');

INSERT INTO Staff VALUES
('S001','Gregory','House','1 Oak St','Sydney','NSW','2000','M','0411000001','1970-06-11','S9',180000,'Surgeon','2010-02-01','D'),
('S002','Meredith','Grey','2 Elm St','Sydney','NSW','2000','F','0411000002','1984-01-20','S8',150000,'Physician','2015-03-15','D'),
('S003','John','Watson','3 Fig St','Melbourne','VIC','3000','M','0411000003','1978-04-04','S8',150000,'Physician','2012-07-01','D'),
('S004','Lisa','Cuddy','4 Gum St','Sydney','NSW','2000','F','0411000004','1972-09-09','S9',200000,'Consultant','2008-01-05','D'),
('S005','Carla','Espinosa','5 Ash St','Parramatta','NSW','2150','F','0411000005','1990-12-12','N5',95000,'Nurse','2018-05-20','N'),
('S006','Joy','Turner','6 Yew St','Sydney','NSW','2000','F','0411000006','1995-03-03','N3',72000,'Nurse','2021-02-01','N'),
('S007','Greg','Focker','7 Ivy St','Melbourne','VIC','3000','M','0411000007','1987-07-07','N4',85000,'Nurse','2019-09-09','N'),
('S008','Abby','Lock','8 Fir St','Geelong','VIC','3220','F','0411000008','1968-02-14','N6',110000,'Matron','2005-11-30','N'),
('S009','Nina','Park','9 Tea St','Sydney','NSW','2000','F','0411000009','2000-08-08','N1',NULL,'Trainee','2026-06-01','N');

INSERT INTO Doctor VALUES ('S001','1001','Surgery'),('S002','1002','Cardiology'),('S003','1003','General'),('S004',NULL,'Cardiology');
INSERT INTO Nurse VALUES ('S005','Senior'),('S006','Junior'),('S007','Senior'),('S008','Head'),('S009','Junior');

INSERT INTO Ward VALUES ('W01','Emergency','Level 1','1111',20),('W02','Cardiac','Level 2','2222',15),('W03','Maternity','Level 3','3333',12),('W04','Surgical','Level 2','4444',25),('W05','Oncology','Level 4','5555',10);
INSERT INTO Ward2014 VALUES ('W01','Emergency','Level 1','1111',20),('W02','Cardiac','Level 2','2222',15),('W03','Maternity','Level 3','3333',10),('W09','Burns','Level 5','9999',8);

INSERT INTO Drug VALUES
('DR000001','Paracetamol','Pain relief','500mg','Oral',5.50),
('DR000002','Amoxicillin','Antibiotic','250mg','Oral',12.00),
('DR000003','Morphine','Strong pain relief','10mg','Injection',45.00),
('DR000004','Insulin','Diabetes control','10 units','Injection',30.00),
('DR000005','Aspirin','Blood thinner','100mg','Oral',4.00),
('DR000006','Ventolin','Asthma relief','2 puffs','Inhaled',12.00),
('DR000007','Warfarin','Anticoagulant','5mg','Oral',22.00);

INSERT INTO MCharges VALUES ('M001','TV rental',8.00),('M002','Parking',20.00),('M003','Crutches hire',35.00),('M004','Private meals',25.00);

INSERT INTO PatMChart VALUES
('C00001','2026-01-10','2026-01-15','Chest pain','Angina','P000000001','W02','S005','S002'),
('C00002','2026-02-15','2026-02-16','Fever','Flu','P000000002','W01','S006','S003'),
('C00003','2026-03-01','2026-03-10','Broken leg','Fracture','P000000003','W04','S007','S001'),
('C00004','2026-03-20','2026-03-25','Chest pain','Arrhythmia','P000000004','W02','S005','S002'),
('C00005','2026-04-05','2026-04-05','Headache','Migraine','P000000005','W01','S006','S003'),
('C00006','2026-06-01','2026-06-08','Cough','Asthma','P000000006','W01','S005','S003'),
('C00007','2026-07-02','2026-07-20','Chest pain','Heart attack','P000000001','W02','S008','S002'),
('C00008','2026-08-12','2026-08-14','Fever','Infection','P000000007','W01','S006','S003'),
('C00009','2026-11-30',NULL,'Abdominal pain','Appendicitis','P000000008','W04','S007','S001'),
('C00010','2026-12-01',NULL,'Dizziness','Hypertension','P000000001','W02','S005','S002'),
('C00001','2026-10-20','2026-10-22','Contractions','Labour','P000000002','W03','S008','S001');

INSERT INTO Bill VALUES
('B0001','2026-01-15','C00001','P000000001'),('B0002','2026-02-16','C00002','P000000002'),('B0003','2026-03-10','C00003','P000000003'),
('B0004','2026-03-25','C00004','P000000004'),('B0005','2026-04-06','C00005','P000000005'),('B0006','2026-06-08','C00006','P000000006'),
('B0007','2026-07-20','C00007','P000000001'),('B0008','2026-08-01','C00007','P000000001'),('B0009','2026-10-22','C00001','P000000002');

INSERT INTO NurseWard VALUES
('2026-01-01','Day','2026-06-30','W02','S005'),('2026-07-01','Night',NULL,'W01','S005'),
('2026-01-01','Night',NULL,'W01','S006'),('2026-01-01','Day',NULL,'W04','S007'),
('2026-01-01','Day','2026-03-31','W01','S008'),('2026-04-01','Day','2026-06-30','W02','S008'),('2026-07-01','Day',NULL,'W03','S008');

INSERT INTO PrescribedDrug VALUES
(2,3,'2026-01-10','2026-01-15','DR000005','C00001','P000000001'),
(1,2,'2026-01-11','2026-01-12','DR000003','C00001','P000000001'),
(2,4,'2026-02-15','2026-02-16','DR000001','C00002','P000000002'),
(1,1,'2026-03-01','2026-03-05','DR000003','C00003','P000000003'),
(2,3,'2026-03-01','2026-03-10','DR000001','C00003','P000000003'),
(1,3,'2026-03-02','2026-03-09','DR000002','C00003','P000000003'),
(1,1,'2026-03-20','2026-03-25','DR000005','C00004','P000000004'),
(2,2,'2026-04-05','2026-04-05','DR000001','C00005','P000000005'),
(2,4,'2026-06-01','2026-06-08','DR000006','C00006','P000000006'),
(1,1,'2026-07-02','2026-07-20','DR000005','C00007','P000000001'),
(3,2,'2026-07-02','2026-07-05','DR000003','C00007','P000000001'),
(1,3,'2026-08-12','2026-08-14','DR000002','C00008','P000000007'),
(1,1,'2026-12-01',NULL,'DR000005','C00010','P000000001'),
(1,2,'2026-10-20','2026-10-22','DR000001','C00001','P000000002');

INSERT INTO MiscItemsUsed VALUES
(5,'M001','C00001','P000000001'),(2,'M002','C00001','P000000001'),(1,'M003','C00003','P000000003'),
(9,'M001','C00003','P000000003'),(3,'M004','C00007','P000000001'),(18,'M001','C00007','P000000001'),
(2,'M002','C00006','P000000006'),(2,'M004','C00001','P000000002');
