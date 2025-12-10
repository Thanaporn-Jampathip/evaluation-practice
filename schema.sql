-- Department table
CREATE TABLE Department (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Employee table
CREATE TABLE Employee (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    isActive BOOLEAN DEFAULT TRUE,
    departmentId INT,
    FOREIGN KEY (departmentId) REFERENCES Department(id)
);

-- Evaluation table
CREATE TABLE Evaluation (
    id INT AUTO_INCREMENT PRIMARY KEY,
    period VARCHAR(10) NOT NULL,
    evaluationYear INT NOT NULL,
    startDate DATE NOT NULL,
    endDate DATE NOT NULL
);

-- Evaluation Topic table
CREATE TABLE EvaluationTopic (
    id INT AUTO_INCREMENT PRIMARY KEY,
    evaluationId INT,
    title VARCHAR(100) NOT NULL,
    description TEXT,
    FOREIGN KEY (evaluationId) REFERENCES Evaluation(id)
);

-- Indicator table
CREATE TABLE Indicator (
    id INT AUTO_INCREMENT PRIMARY KEY,
    topicId INT,
    title VARCHAR(100) NOT NULL,
    description TEXT,
    indicatorType VARCHAR(10) NOT NULL,
    evidenceDescription VARCHAR(100),
    FOREIGN KEY (topicId) REFERENCES EvaluationTopic(id)
);
-- Indicator Level table
CREATE TABLE IndicatorLevel (
    id INT AUTO_INCREMENT PRIMARY KEY,
    indicatorId INT,
    level INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    FOREIGN KEY (indicatorId) REFERENCES Indicator(id)
);

-- Evaluation Allocation table
CREATE TABLE EvaluationAllocation (
    id INT AUTO_INCREMENT PRIMARY KEY,
    evaluationId INT,
    evaluatorId INT,
    evaluateeId INT,
    evaluationComment TEXT,
    -- Foreign keys
    FOREIGN KEY (evaluationId) REFERENCES Evaluation(id),
    FOREIGN KEY (evaluatorId) REFERENCES Employee(id),
    FOREIGN KEY (evaluateeId) REFERENCES Employee(id)
);

--  Self Indicator Resulr table
CREATE TABLE SelfIndicatorResult (
    id INT AUTO_INCREMENT PRIMARY KEY,
    allocationId INT,
    indicatorId INT,
    selectedLevelId INT,
    evidenceUrl VARCHAR(255),
    evidenceFilePath VARCHAR(255),
    -- FOREIGN KEY
    FOREIGN KEY (allocationId) REFERENCES EvaluationAllocation(id),
    FOREIGN KEY (indicatorId) REFERENCES Indicator(id),
    FOREIGN KEY (selectedLevelId) REFERENCES IndicatorLevel(id)
);

-- Indicator Result table
CREATE TABLE IndicatorResult (
    id INT AUTO_INCREMENT PRIMARY KEY,
    allocationId INT,
    indicatorId INT,
    selectedLevelId INT,
    -- FOREIGN KEY
    FOREIGN KEY (allocationId) REFERENCES EvaluationAllocation(id),
    FOREIGN KEY (indicatorId) REFERENCES Indicator(id),
    FOREIGN KEY (selectedLevelId) REFERENCES IndicatorLevel(id)
);


-- Data
-- Departments
INSERT INTO Department (name) VALUES
('Human Resources'),
('Finance'),
('IT'),
('Marketing'),
('Operations'),
('Sales');

-- Employees
INSERT INTO Employee (name, email, password, departmentId) VALUES
('Alice Johnson', 'alice.j@gmail.com', 'alice123', 1),
('Bob Smith', 'bob.s@gmail.com', 'bob123', 2),
('Charlie Brown', 'charlie.b@gmail.com', 'charlie123', 3),
('Diana Prince', 'diana.p@gmail.com', 'diana123', 4),
('Edward Norton', 'edward.n@gmail.com', 'edward123', 5),
('Fiona Green', 'fiona.g@gmail.com', 'fiona123', 6),
('George Miller', 'george.m@gmail.com', 'george123', 1),
('Hannah Lee', 'hannah.l@gmail.com', 'hannah123', 2),
('Ivan Petrov', 'ivan.p@gmail.com', 'ivan123', 3),
('Julia Roberts', 'julia.r@gmail.com', 'julia123', 4);

-- Evaluation
INSERT INTO Evaluation (period, evaluationYear, startDate, endDate) VALUES
('Q1-Q2', 2024, '2024-01-01', '2024-06-30');

-- Evaluation Topics
INSERT INTO EvaluationTopic (evaluationId, title, description) VALUES
(1, 'การทำงานเป็นทีม', 'ประเมินความสามารถในการทำงานร่วมกับผู้อื่น'),
(1, 'ความรับผิดชอบ', 'ประเมินความรับผิดชอบต่องานที่ได้รับมอบหมาย'),
(1, 'การพัฒนาตนเอง', 'ประเมินการพัฒนาทักษะและความรู้');

-- Indicator
INSERT INTO Indicator (topicId, title, description, indicatorType, evidenceDescription) VALUES
(1, 'การสื่อสารในทีม', 'ความสามารถในการสื่อสารและประสานงานกับสมาชิกในทีม', 'Scale', 'ตัวอย่างการสื่อสารที่มีประสิทธิภาพ'),
(2, 'การส่งงานตรงเวลา', 'ความสามารถในการส่งงานตามกำหนดเวลา', 'Scale', 'บันทึกการส่งงาน'),
(3, 'การเข้าอบรม', 'เข้าร่วมการอบรมหรือสัมมนาเพื่อพัฒนาตนเอง', 'Yes/No', 'ใบประกาศหรือเอกสารการอบรม');

-- Indicator Levels
INSERT INTO IndicatorLevel (indicatorId, level, title) VALUES
(1, 1, 'ต้องปรับปรุง - สื่อสารไม่ชัดเจน'),
(1, 2, 'พอใช้ - สื่อสารได้บางครั้ง'),
(1, 3, 'ดี - สื่อสารได้ชัดเจน'),
(1, 4, 'ดีมาก - สื่อสารได้ดีและสร้างสรรค์'),
(1, 5, 'ดีเยี่ยม - เป็นแบบอย่างในการสื่อสาร'),
(2, 1, 'ต้องปรับปรุง - ส่งงานล่าช้าบ่อยครั้ง'),
(2, 2, 'พอใช้ - ส่งงานล่าช้าบางครั้ง'),
(2, 3, 'ดี - ส่งงานตรงเวลาส่วนใหญ่'),
(2, 4, 'ดีมาก - ส่งงานตรงเวลาเสมอ'),
(2, 5, 'ดีเยี่ยม - ส่งงานก่อนกำหนดเสมอ'),
(3, 0, 'ไม่ได้เข้าอบรม'),
(3, 1, 'เข้าอบรมแล้ว');

-- Evaluation Allocation
INSERT INTO EvaluationAllocation (evaluationId, evaluatorId, evaluateeId, evaluationComment) VALUES
(1, 1, 2, 'Bob มีการทำงานที่ดีมาก'),
(1, 1, 3, 'Charlie ควรพัฒนาการสื่อสารเพิ่มเติม'),
(1, 1, 4, 'Diana เป็นทีมเพลเยอร์ที่ดี'),
(1, 2, 1, 'Alice เป็นผู้นำที่ดี'),
(1, 2, 5, 'Edward มีความรับผิดชอบสูง'),
(1, 3, 6, 'Fiona ส่งงานตรงเวลาเสมอ'),
(1, 3, 7, 'George มีการพัฒนาตัวเองอย่างต่อเนื่อง'),
(1, 4, 8, 'Hannah ทำงานร่วมกับทีมได้ดี'),
(1, 4, 9, 'Ivan มีความคิดสร้างสรรค์'),
(1, 5, 10, 'Julia เป็นพนักงานที่มีศักยภาพสูง');

-- Self Indicator Result
INSERT INTO SelfIndicatorResult (allocationId, indicatorId, selectedLevelId, evidenceUrl, evidenceFilePath) VALUES
(1, 1, 4, 'https://example.com/bob/communication', '/uploads/bob_comm.pdf'),
(1, 2, 5, 'https://example.com/bob/timeline', '/uploads/bob_timeline.pdf'),
(1, 3, 12, 'https://example.com/bob/training', '/uploads/bob_cert.pdf'),
(2, 1, 2, 'https://example.com/charlie/communication', '/uploads/charlie_comm.pdf'),
(2, 2, 3, 'https://example.com/charlie/timeline', '/uploads/charlie_timeline.pdf'),
(2, 3, 12, 'https://example.com/charlie/training', '/uploads/charlie_cert.pdf'),
(3, 1, 5, 'https://example.com/diana/communication', '/uploads/diana_comm.pdf'),
(3, 2, 4, 'https://example.com/diana/timeline', '/uploads/diana_timeline.pdf'),
(3, 3, 12, 'https://example.com/diana/training', '/uploads/diana_cert.pdf'),
(4, 1, 5, 'https://example.com/alice/communication', '/uploads/alice_comm.pdf'),
(4, 2, 4, 'https://example.com/alice/timeline', '/uploads/alice_timeline.pdf'),
(4, 3, 12, 'https://example.com/alice/training', '/uploads/alice_cert.pdf'),
(5, 1, 4, 'https://example.com/edward/communication', '/uploads/edward_comm.pdf'),
(5, 2, 5, 'https://example.com/edward/timeline', '/uploads/edward_timeline.pdf'),
(5, 3, 12, 'https://example.com/edward/training', '/uploads/edward_cert.pdf'),
(6, 1, 3, 'https://example.com/fiona/communication', '/uploads/fiona_comm.pdf'),
(6, 2, 5, 'https://example.com/fiona/timeline', '/uploads/fiona_timeline.pdf'),
(6, 3, 12, 'https://example.com/fiona/training', '/uploads/fiona_cert.pdf'),
(7, 1, 4, 'https://example.com/george/communication', '/uploads/george_comm.pdf'),
(7, 2, 4, 'https://example.com/george/timeline', '/uploads/george_timeline.pdf'),
(7, 3, 12, 'https://example.com/george/training', '/uploads/george_cert.pdf'),
(8, 1, 4, 'https://example.com/hannah/communication', '/uploads/hannah_comm.pdf'),
(8, 2, 3, 'https://example.com/hannah/timeline', '/uploads/hannah_timeline.pdf'),
(8, 3, 11, 'https://example.com/hannah/training', NULL),
(9, 1, 5, 'https://example.com/ivan/communication', '/uploads/ivan_comm.pdf'),
(9, 2, 4, 'https://example.com/ivan/timeline', '/uploads/ivan_timeline.pdf'),
(9, 3, 12, 'https://example.com/ivan/training', '/uploads/ivan_cert.pdf'),
(10, 1, 5, 'https://example.com/julia/communication', '/uploads/julia_comm.pdf'),
(10, 2, 5, 'https://example.com/julia/timeline', '/uploads/julia_timeline.pdf'),
(10, 3, 12, 'https://example.com/julia/training', '/uploads/julia_cert.pdf');

-- Indicator Result
INSERT INTO IndicatorResult (allocationId, indicatorId, selectedLevelId) VALUES
(1, 1, 4),
(1, 2, 5),
(1, 3, 12),
(2, 1, 2),
(2, 2, 3),
(2, 3, 12),
(3, 1, 5),
(3, 2, 4),
(3, 3, 12),
(4, 1, 5),
(4, 2, 4),
(4, 3, 12),
(5, 1, 4),
(5, 2, 5),
(5, 3, 12),
(6, 1, 3),
(6, 2, 5),
(6, 3, 12),
(7, 1, 4),
(7, 2, 4),
(7, 3, 12),
(8, 1, 4),
(8, 2, 3),
(8, 3, 11),
(9, 1, 5),
(9, 2, 4),
(9, 3, 12),
(10, 1, 5),
(10, 2, 5),
(10, 3, 12);