CREATE DATABASE IF NOT EXISTS university_library;
USE university_library;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

CREATE TABLE `authors` (
  `Author_ID` int(4) NOT NULL,
  `Full_Name` varchar(150) NOT NULL,
  `Nationality` varchar(50) NOT NULL,
  `Date_of_birth` date NOT NULL,
  `Biography` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `authors` (`Author_ID`, `Full_Name`, `Nationality`, `Date_of_birth`, `Biography`) VALUES
(11, 'William Shakespeare', 'English', '1564-04-23', 'English playwright and poet famous for Hamlet, Macbeth, and Romeo and Juliet.'),
(12, 'Jane Austen', 'English', '1775-12-16', 'Renowned English novelist known for works like Pride and Prejudice and Sense and Sensibility.'),
(13, 'Mark Twain', 'American', '1835-11-30', 'Famous American author and humorist, known for The Adventures of Tom Sawyer and Adventures of Huckleberry Finn.'),
(14, 'Charles Dickens', 'English', '1812-02-07', 'Prolific English writer and social critic, known for novels such as A Tale of Two Cities and Great Expectations.'),
(15, 'Leo Tolstoy', 'Russian', '1828-09-09', 'Renowned Russian author known for epic novels like War and Peace and Anna Karenina.'),
(16, 'Ernest Hemingway', 'American', '1899-07-21', 'Influential American novelist and short story writer, known for works like The Old Man and the Sea and A Farewell to Arms.'),
(17, 'F. Scott Fitzgerald', 'American', '1896-09-24', 'American novelist and short story writer, famous for The Great Gatsby and Tender Is the Night.'),
(18, 'George Orwell', 'British', '1903-06-25', 'English novelist and essayist, known for dystopian works like 1984 and Animal Farm.'),
(19, 'J.K. Rowling', 'British', '1965-07-31', 'British author best known for the Harry Potter series, which has become a global phenomenon.'),
(20, 'Rabindranath Tagore', 'Indian', '1861-05-07', 'Renowned Indian poet, writer, and philosopher, awarded the Nobel Prize in Literature in 1913 for his work Gitanjali.'),
(21, 'Kazi Nazrul Islam', 'Bangladeshi', '1899-05-24', 'Famous Bengali poet, writer, and musician, known as the \"Rebel Poet\" for his revolutionary works.'),
(22, 'Jibanananda Das', 'Indian', '1899-02-17', 'Prominent Bengali poet and writer, known for his modernist poetry and contributions to Bengali literature.'),
(23, 'Paulo Coelho', 'Brazilian', '1947-08-24', 'Brazilian lyricist and novelist, best known for his novel The Alchemist, which has been translated into many languages.'),
(24, 'Gabriel Garcia Marquez', 'Colombian', '1927-03-06', 'Colombian novelist and journalist, awarded the Nobel Prize in Literature in 1982 for his work One Hundred Years of Solitude.'),
(25, 'Haruki Murakami', 'Japanese', '1949-01-12', 'Contemporary Japanese writer known for his surreal and magical realist novels, including Norwegian Wood and Kafka on the Shore.'),
(26, 'Chinua Achebe', 'Nigerian', '1930-11-16', 'Nigerian novelist, poet, and critic, best known for his novel Things Fall Apart, which addresses the impacts of colonialism in Africa.'),
(27, 'Toni Morrison', 'American', '1931-02-18', 'American novelist and Nobel laureate, known for her works exploring African American identity, including Beloved and Song of Solomon.'),
(28, 'Virginia Woolf', 'British', '1882-01-25', 'English writer and modernist, known for her novels Mrs Dalloway and To the Lighthouse, as well as her essays on literature and feminism.'),
(29, 'James Joyce', 'Irish', '1882-02-02', 'Irish novelist and poet, famous for his complex works such as Ulysses and Finnegans Wake, which revolutionized modernist literature.'),
(30, 'Homer', 'Greek', '0000-00-00', 'Ancient Greek poet traditionally said to be the author of the epic poems the Iliad and the Odyssey.'),
(31, 'Stephen Hawking', 'British', '1942-01-08', 'Theoretical physicist known for his contributions to cosmology and books on the universe.'),
(32, 'Yuval Noah Harari', 'Israeli', '1976-02-24', 'Historian and author known for books exploring human history and the future.'),
(33, 'Dan Brown', 'American', '1964-06-22', 'American novelist famous for mystery and thriller novels.'),
(34, 'Agatha Christie', 'British', '1890-09-15', 'Famous mystery novelist known as the Queen of Crime.'),
(35, 'Robert Kiyosaki', 'American', '1947-04-08', 'Author and entrepreneur known for books about personal finance and investing.'),
(36, 'Sun Tzu', 'Chinese', '0000-00-00', 'Ancient Chinese military strategist traditionally credited with writing The Art of War.'),
(37, 'Franz Kafka', 'Czech', '1883-07-03', 'German-speaking novelist and short story writer known for his existential themes.'),
(38, 'Stephen King', 'American', '1947-09-21', 'American author famous for horror, supernatural fiction, and suspense novels.'),
(39, 'Isaac Asimov', 'American', '1920-01-02', 'American science fiction writer and biochemist known for the Foundation series.'),
(40, 'Daniel Kahneman', 'Israeli-American', '1934-03-05', 'Psychologist and Nobel laureate known for research on judgment and decision-making.');

CREATE TABLE `books` (
  `Book_ID` int(4) NOT NULL,
  `Title` varchar(200) NOT NULL,
  `ISBN` varchar(17) NOT NULL,
  `Publication_Year` int(4) NOT NULL,
  `Catagory` ENUM('COMPUTER_SCIENCE','MATHEMATICS','HISTORY','GENERAL_KNOWLEDGE','LITERATURE','FICTION','SCIENCE','FINANCE','PSYCHOLOGY','FANTASY','POETRY','PHILOSOPHY','MYSTERY','STRATEGY','HORROR','SCIENCE_FICTION') NOT NULL,
  `Edition` varchar(20) NOT NULL,
  `Availability_Status` enum('Available','Borrowed','Reserved','Damaged','Unavailable') NOT NULL,
  `Publisher_ID` int(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `books` (`Book_ID`, `Title`, `ISBN`, `Publication_Year`, `Catagory`, `Edition`, `Availability_Status`, `Publisher_ID`) VALUES
(1, 'Hamlet', '9780141396507', 1603, 'LITERATURE', 'Modern Edition', 'Available', 1),
(2, 'Macbeth', '9780141396484', 1606, 'LITERATURE', 'Classic Edition', 'Available', 1),
(3, 'Pride and Prejudice', '9780063251922', 1813, 'FICTION', 'Deluxe Edition', 'Available', 2),
(4, 'Sense and Sensibility', '9780062671395', 1811, 'FICTION', 'Modern Edition', 'Available', 2),
(5, 'The Adventures of Tom Sawyer', '9781503215672', 1876, 'FICTION', 'Classic Edition', 'Available', 3),
(6, 'Adventures of Huckleberry Finn', '9781503211384', 1884, 'FICTION', 'Revised Edition', 'Available', 3),
(7, 'Oliver Twist', '9780141439747', 1838, 'FICTION', 'Classic Edition', 'Available', 4),
(8, 'A Tale of Two Cities', '9780141439600', 1859, 'FICTION', 'Modern Edition', 'Available', 4),
(9, 'War and Peace', '9780199232765', 1869, 'FICTION', 'Oxford Edition', 'Available', 5),
(10, 'Anna Karenina', '9780199536061', 1878, 'FICTION', 'Revised Edition', 'Available', 5),
(11, 'The Old Man and the Sea', '9780684801223', 1952, 'FICTION', 'Classic Edition', 'Available', 1),
(12, 'A Farewell to Arms', '9780684801469', 1929, 'FICTION', 'Modern Edition', 'Available', 1),
(13, 'The Great Gatsby', '9780743273565', 1925, 'FICTION', 'Revised Edition', 'Available', 10),
(14, 'Tender Is the Night', '9780684801544', 1934, 'FICTION', 'Classic Edition', 'Available', 10),
(15, '1984', '9780451524935', 1949, 'FICTION', 'Modern Edition', 'Available', 8),
(16, 'Animal Farm', '9780451526342', 1945, 'FICTION', 'Classic Edition', 'Available', 8),
(17, 'Harry Potter and the Philosopher\'s Stone', '9780590353427', 1997, 'FANTASY', 'Special Edition', 'Available', 9),
(18, 'Harry Potter and the Chamber of Secrets', '9780439064873', 1998, 'FANTASY', 'Special Edition', 'Available', 9),
(19, 'Gitanjali', '9788171671014', 1910, 'POETRY', 'Bengali Edition', 'Available', 17),
(20, 'Gora', '9788171671021', 1910, 'FICTION', 'Bengali Edition', 'Available', 17),
(21, 'Agnibina', '9789840751234', 1922, 'POETRY', 'Bengali Edition', 'Available', 18),
(22, 'Bisher Bashi', '9789840751241', 1924, 'POETRY', 'Bengali Edition', 'Available', 18),
(23, 'Ruposhi Bangla', '9789848765123', 1957, 'POETRY', 'Bengali Edition', 'Available', 19),
(24, 'Banalata Sen', '9789848765130', 1942, 'POETRY', 'Bengali Edition', 'Available', 19),
(25, 'The Alchemist', '9780062315007', 1988, 'FICTION', 'International Editio', 'Available', 2),
(26, 'Brida', '9780061578942', 1990, 'FANTASY', 'Modern Edition', 'Available', 2),
(27, 'One Hundred Years of Solitude', '9780060883287', 1967, 'FICTION', 'Classic Edition', 'Available', 10),
(28, 'Love in the Time of Cholera', '9780307389732', 1985, 'FICTION', 'Modern Edition', 'Available', 10),
(29, 'Norwegian Wood', '9780375704024', 1987, 'FICTION', 'International Editio', 'Available', 15),
(30, 'Kafka on the Shore', '9781400079278', 2002, 'FANTASY', 'Modern Edition', 'Available', 15),
(31, 'Things Fall Apart', '9780385474542', 1958, 'FICTION', 'Classic Edition', 'Available', 16),
(32, 'No Longer at Ease', '9780385474559', 1960, 'FICTION', 'Modern Edition', 'Available', 16),
(33, 'Beloved', '9781400033416', 1987, 'FICTION', 'Modern Edition', 'Available', 10),
(34, 'The Bluest Eye', '9780307278449', 1970, 'FICTION', 'Classic Edition', 'Available', 10),
(35, 'Mrs Dalloway', '9780156628709', 1925, 'FICTION', 'Classic Edition', 'Available', 14),
(36, 'To the Lighthouse', '9780156907392', 1927, 'FICTION', 'Modern Edition', 'Available', 14),
(37, 'Ulysses', '9780199535675', 1922, 'LITERATURE', 'Oxford Edition', 'Available', 5),
(38, 'Dubliners', '9780199536433', 1914, 'LITERATURE', 'Classic Edition', 'Available', 5),
(39, 'The Iliad', '9780140275360', -750, 'POETRY', 'Classic Edition', 'Available', 1),
(40, 'The Odyssey', '9780140268867', -700, 'POETRY', 'Modern Edition', 'Available', 1),
(41, 'A Brief History of Time', '9780553380163', 1988, 'SCIENCE', 'Revised Edition', 'Available', 1),
(42, 'The Universe in a Nutshell', '9780553802023', 2001, 'SCIENCE', 'First Edition', 'Available', 1),
(43, 'Brief Answers to the Big Questions', '9781473695986', 2018, 'SCIENCE', 'First Edition', 'Available', 1),
(44, 'Sapiens', '9780062316097', 2011, 'HISTORY', 'First Edition', 'Available', 2),
(45, 'Homo Deus', '9780062464316', 2015, 'PHILOSOPHY', 'First Edition', 'Available', 2),
(46, 'The Da Vinci Code', '9780307474278', 2003, 'MYSTERY', 'Special Edition', 'Available', 10),
(47, 'Angels and Demons', '9780671027360', 2000, 'MYSTERY', 'Revised Edition', 'Available', 10),
(48, 'Murder on the Orient Express', '9780062693662', 1934, 'MYSTERY', 'Classic Edition', 'Available', 3),
(49, 'And Then There Were None', '9780062073488', 1939, 'MYSTERY', 'Classic Edition', 'Available', 3),
(50, 'The Murder of Roger Ackroyd', '9780062073563', 1926, 'MYSTERY', 'Modern Edition', 'Available', 3),
(51, 'Rich Dad Poor Dad', '9781612680194', 1997, 'FINANCE', 'Revised Edition', 'Available', 2),
(52, 'Cashflow Quadrant', '9781612680057', 1998, 'FINANCE', 'First Edition', 'Available', 2),
(53, 'The Art of War', '9780195014761', -500, 'STRATEGY', 'Oxford Edition', 'Available', 5),
(54, 'The Metamorphosis', '9780553213690', 1915, 'FICTION', 'Classic Edition', 'Available', 8),
(55, 'The Trial', '9780805209990', 1925, 'FICTION', 'Modern Edition', 'Available', 8),
(56, 'The Shining', '9780307743657', 1977, 'HORROR', 'Special Edition', 'Available', 9),
(57, 'IT', '9781501142970', 1986, 'HORROR', 'Revised Edition', 'Available', 9),
(58, 'Foundation', '9780553293357', 1951, 'SCIENCE_FICTION', 'Classic Edition', 'Available', 1),
(59, 'I, Robot', '9780553382563', 1950, 'SCIENCE_FICTION', 'Modern Edition', 'Available', 1),
(60, 'Thinking, Fast and Slow', '9780374533557', 2011, 'PSYCHOLOGY', 'First Edition', 'Available', 14);

CREATE TABLE `book_author` (
  `Book_ID` int(4) NOT NULL,
  `Author_ID` int(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `book_author` (`Book_ID`, `Author_ID`) VALUES
(1, 11),
(2, 11),
(3, 12),
(4, 12),
(5, 13),
(6, 13),
(7, 14),
(8, 14),
(9, 15),
(10, 15),
(11, 16),
(12, 16),
(13, 17),
(14, 17),
(15, 18),
(16, 18),
(17, 19),
(18, 19),
(19, 20),
(20, 20),
(21, 21),
(22, 21),
(23, 22),
(24, 22),
(25, 23),
(26, 23),
(27, 24),
(28, 24),
(29, 25),
(30, 25),
(31, 26),
(32, 26),
(33, 27),
(34, 27),
(35, 28),
(36, 28),
(37, 29),
(38, 29),
(39, 30),
(40, 30),
(41, 31),
(42, 31),
(43, 31),
(44, 32),
(45, 32),
(46, 33),
(47, 33),
(48, 34),
(49, 34),
(50, 34),
(51, 35),
(52, 35),
(53, 36),
(54, 37),
(55, 37),
(56, 38),
(57, 38),
(58, 39),
(59, 39),
(60, 40);

CREATE TABLE `borrowing_records` (
  `Borrow_ID` int(4) NOT NULL,
  `Issue_Date` date NOT NULL,
  `Due_Date` date NOT NULL,
  `Return_Date` date DEFAULT NULL,
  `Book_ID` int(4) NOT NULL,
  `Member_ID` int(4) NOT NULL
) ;

INSERT INTO `borrowing_records` (`Borrow_ID`, `Issue_Date`, `Due_Date`, `Return_Date`, `Book_ID`, `Member_ID`) VALUES
(1, '2026-09-01', '2026-09-15', '2026-09-20', 17, 1),
(2, '2026-09-05', '2026-09-19', '2026-09-25', 42, 2),
(3, '2026-09-10', '2026-09-24', '2026-09-22', 8, 3),
(4, '2026-09-15', '2026-09-29', '2026-10-05', 55, 5),
(5, '2026-09-20', '2026-10-04', NULL, 31, 6),
(6, '2026-10-01', '2026-10-15', '2026-10-18', 12, 7),
(7, '2026-10-05', '2026-10-19', NULL, 49, 8),
(8, '2026-10-10', '2026-10-24', '2026-10-23', 3, 9),
(9, '2026-10-15', '2026-10-29', '2026-11-02', 38, 10),
(10, '2026-10-20', '2026-11-03', NULL, 58, 11),
(11, '2026-10-22', '2026-11-05', NULL, 23, 12),
(12, '2026-10-24', '2026-11-07', '2026-11-03', 46, 16),
(13, '2026-10-26', '2026-11-09', NULL, 11, 17),
(14, '2026-10-28', '2026-11-11', '2026-11-06', 34, 21),
(15, '2026-10-30', '2026-11-13', NULL, 52, 24);

DELIMITER $$
CREATE TRIGGER `check_book_availability`
BEFORE INSERT ON `borrowing_records`
FOR EACH ROW
BEGIN
    IF (SELECT Availability_Status FROM books
        WHERE Book_ID = NEW.Book_ID) <> 'Available'
    THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Book is not available';
    END IF;
END$$
DELIMITER ;

CREATE TABLE `fines` (
  `Fine_ID` int(4) NOT NULL,
  `Fine_Amount` decimal(10,2) NOT NULL,
  `Payment_Date` date DEFAULT NULL,
  `Payment_Status` enum('Pending','Paid','PARTIALLY_PAID') NOT NULL,
  `Borrow_ID` int(4) NOT NULL,
  `Overdue_Days` int(11) DEFAULT NULL,
  `Daily_Fine_Rate` decimal(10,2) DEFAULT NULL
) ;

INSERT INTO `fines` (`Fine_ID`, `Fine_Amount`, `Payment_Date`, `Payment_Status`, `Borrow_ID`, `Overdue_Days`, `Daily_Fine_Rate`) VALUES
(1, 185.00, '2026-09-22', 'Paid', 5, 6, 5.00),
(2, 110.00, NULL, 'Pending', 7, 10, 5.00),
(3, 35.00, '2026-10-06', 'Paid', 10, 4, 5.00),
(4, 25.00, NULL, 'Pending', 11, 8, 5.00),
(5, 5.00, '2026-11-03', 'Paid', 13, 5, 5.00);

DELIMITER $$
CREATE TRIGGER `Calculate_Fine` BEFORE UPDATE ON `fines` FOR EACH ROW BEGIN
    SET NEW.Fine_Amount =
        NEW.Overdue_Days * NEW.Daily_Fine_Rate;
END
$$
DELIMITER ;

CREATE TABLE `members` (
  `member_ID` int(4) NOT NULL,
  `Full_name` varchar(100) NOT NULL,
  `Phone_number` int(11) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Membership_type` enum('Student','Faculty','Librarian','Admin') NOT NULL,
  `Registration_date` date NOT NULL,
  `Status` enum('Active','Inactive','Suspended','Expired') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `members` (`member_ID`, `Full_name`, `Phone_number`, `Email`, `Membership_type`, `Registration_date`, `Status`) VALUES
(1, 'MD. Rafid Hasan', 1712345601, 'rafid.hasan@example.com', 'Student', '2026-01-15', 'Active'),
(2, 'Nusrat Jahan', 1812345602, 'nusrat.jahan@example.com', 'Student', '2026-02-10', 'Active'),
(3, 'Sakib Ahmed', 1912345603, 'sakib.ahmed@example.com', 'Student', '2025-09-12', 'Active'),
(4, 'Mehedi Hasan', 1612345604, 'mehedi.hasan@example.com', 'Student', '2025-03-20', 'Expired'),
(5, 'Tasnim Akter', 1512345605, 'tasnim.akter@example.com', 'Student', '2026-03-05', 'Active'),
(6, 'Fahim Rahman', 1712345606, 'fahim.rahman@example.com', 'Student', '2025-01-18', 'Inactive'),
(7, 'Sumaiya Islam', 1812345607, 'sumaiya.islam@example.com', 'Student', '2026-04-11', 'Active'),
(8, 'Md. Tanvir Hossain', 1912345608, 'tanvir.hossain@example.com', 'Student', '2025-06-25', 'Suspended'),
(9, 'Ayesha Siddika', 1612345609, 'ayesha.siddika@example.com', 'Student', '2026-05-14', 'Active'),
(10, 'Nafis Rahman', 1512345610, 'nafis.rahman@example.com', 'Student', '2025-02-08', 'Expired'),
(11, 'Md. Arif Mahmud', 1712345611, 'arif.mahmud@example.com', 'Student', '2026-06-01', 'Active'),
(12, 'Maliha Chowdhury', 1812345612, 'maliha.chowdhury@example.com', 'Student', '2025-11-19', 'Inactive'),
(13, 'Md. Shahriar Kabir', 1912345613, 'shahriar.kabir@example.com', 'Student', '2026-07-22', 'Active'),
(14, 'Farzana Rahman', 1612345614, 'farzana.rahman@example.com', 'Student', '2025-04-16', 'Suspended'),
(15, 'Imran Hossain', 1512345615, 'imran.hossain@example.com', 'Student', '2026-08-09', 'Active'),
(16, 'Dr. Mahmudul Islam', 1712345616, 'mahmudul.islam@example.com', 'Faculty', '2024-01-10', 'Active'),
(17, 'Dr. Nusrat Karim', 1812345617, 'nusrat.karim@example.com', 'Faculty', '2024-03-15', 'Active'),
(18, 'Professor Anisur Rahman', 1912345618, 'anisur.rahman@example.com', 'Faculty', '2023-09-20', 'Active'),
(19, 'Dr. Sharmeen Akter', 1612345619, 'sharmeen.akter@example.com', 'Faculty', '2023-02-12', 'Inactive'),
(20, 'Professor Kamal Hossain', 1512345620, 'kamal.hossain@example.com', 'Faculty', '2022-06-18', 'Active'),
(21, 'Abdul Karim', 1712345621, 'abdul.karim@example.com', 'Librarian', '2023-01-05', 'Active'),
(22, 'Mst. Salma Begum', 1812345622, 'salma.begum@example.com', 'Librarian', '2022-08-14', 'Active'),
(23, 'Rezaul Islam', 1912345623, 'rezaul.islam@example.com', 'Librarian', '2021-11-25', 'Inactive'),
(24, 'Shirin Akter', 1612345624, 'shirin.akter@example.com', 'Librarian', '2024-05-19', 'Active'),
(25, 'Mohammad Ali', 1512345625, 'mohammad.ali@example.com', 'Librarian', '2023-07-30', 'Suspended'),
(26, 'Faisal Ahmed', 1712345626, 'faisal.ahmed@example.com', 'Student', '2022-01-12', 'Active'),
(27, 'Nabila Sultana', 1812345627, 'nabila.sultana@example.com', 'Student', '2023-04-22', 'Active'),
(28, 'Shahidul Alam', 1912345628, 'shahidul.alam@example.com', 'Admin', '2021-10-08', 'Active'),
(29, 'Rumana Haque', 1612345629, 'rumana.haque@example.com', 'Admin', '2024-02-17', 'Inactive'),
(30, 'Asif Mahmud', 1512345630, 'asif.mahmud@example.com', 'Admin', '2025-12-01', 'Active');

CREATE TABLE `publishers` (
  `Publisher_ID` int(4) NOT NULL,
  `Publisher_name` varchar(100) NOT NULL,
  `address` varchar(255) NOT NULL,
  `Contact_number` int(11) NOT NULL,
  `Website` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `publishers` (`Publisher_ID`, `Publisher_name`, `address`, `Contact_number`, `Website`) VALUES
(1, 'Penguin Random House', 'New York, USA', 1710000001, 'https://www.penguinrandomhouse.com'),
(2, 'HarperCollins Publishers', 'New York, USA', 1710000002, 'https://www.harpercollins.com'),
(3, 'Simon & Schuster', 'New York, USA', 1710000003, 'https://www.simonandschuster.com'),
(4, 'Macmillan Publishers', 'New York, USA', 1710000004, 'https://www.macmillan.com'),
(5, 'Oxford University Press', 'Oxford, UK', 1710000005, 'https://global.oup.com'),
(6, 'Cambridge University Press', 'Cambridge, UK', 1710000006, 'https://www.cambridge.org'),
(7, 'Bloomsbury Publishing', 'London, UK', 1710000007, 'https://www.bloomsbury.com'),
(8, 'Hachette Livre', 'Paris, France', 1710000008, 'https://www.hachette.com'),
(9, 'Scholastic Corporation', 'New York, USA', 1710000009, 'https://www.scholastic.com'),
(10, 'Vintage Books', 'New York, USA', 1710000010, 'https://www.penguinrandomhouse.com'),
(11, 'Wiley', 'Hoboken, USA', 1710000011, 'https://www.wiley.com'),
(12, 'Pearson Education', 'London, UK', 1710000012, 'https://www.pearson.com'),
(13, 'McGraw Hill', 'New York, USA', 1710000013, 'https://www.mheducation.com'),
(14, 'Faber & Faber', 'London, UK', 1710000014, 'https://www.faber.co.uk'),
(15, 'Allen & Unwin', 'Sydney, Australia', 1710000015, 'https://www.allenandunwin.com'),
(16, 'Rupa Publications', 'New Delhi, India', 1710000016, 'https://rupapublications.co.in'),
(17, 'Ananda Publishers', 'Kolkata, India', 1710000017, 'https://www.anandapub.in'),
(18, 'Bangla Academy', 'Dhaka, Bangladesh', 1710000018, 'https://banglaacademy.gov.bd'),
(19, 'Prothoma Prokashon', 'Dhaka, Bangladesh', 1710000019, 'https://www.prothoma.com'),
(20, 'The University Press Limited', 'Dhaka, Bangladesh', 1710000020, 'https://uplbooks.com');

CREATE TABLE `reservations` (
  `Reservation_ID` int(4) NOT NULL,
  `Reservation_Date` date NOT NULL,
  `Expire_Date` date NOT NULL,
  `Reservation_Status` enum('Pending','Approved','Cancelled','Fulfilled') NOT NULL,
  `Book_ID` int(4) NOT NULL,
  `MemberID` int(4) NOT NULL
) ;

INSERT INTO `reservations` (`Reservation_ID`, `Reservation_Date`, `Expire_Date`, `Reservation_Status`, `Book_ID`, `MemberID`) VALUES
(1, '2026-10-25', '2026-11-08', 'Pending', 12, 1),
(2, '2026-10-26', '2026-11-09', 'Approved', 34, 2),
(3, '2026-10-27', '2026-11-10', 'Approved', 7, 3),
(4, '2026-10-28', '2026-11-11', 'Pending', 45, 5),
(5, '2026-10-29', '2026-11-12', 'Cancelled', 21, 6),
(6, '2026-10-30', '2026-11-13', 'Approved', 56, 7),
(7, '2026-11-01', '2026-11-15', 'Pending', 9, 8),
(8, '2026-11-02', '2026-11-16', 'Fulfilled', 41, 16),
(9, '2026-11-03', '2026-11-17', 'Pending', 28, 21);

DELIMITER $$
CREATE TRIGGER `Log_Deleted_Reservation` AFTER DELETE ON `reservations` FOR EACH ROW BEGIN
INSERT INTO reservation_log
(Reservation_ID, Reservation_Date, Expire_Date,
    Reservation_Status, Book_ID, MemberID, Deleted_At)
VALUES
(OLD.Reservation_ID, OLD.Reservation_Date, OLD.Expire_Date,
OLD.Reservation_Status, OLD.Book_ID, OLD.MemberID, NOW());
END
$$
DELIMITER ;

CREATE TABLE `reservation_log` (
  `Log_ID` int(11) NOT NULL,
  `Reservation_ID` int(11) DEFAULT NULL,
  `Reservation_Date` date DEFAULT NULL,
  `Expire_Date` date DEFAULT NULL,
  `Reservation_Status` varchar(30) DEFAULT NULL,
  `Book_ID` int(11) DEFAULT NULL,
  `MemberID` int(11) DEFAULT NULL,
  `Deleted_At` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `reservation_log` (`Log_ID`, `Reservation_ID`, `Reservation_Date`, `Expire_Date`, `Reservation_Status`, `Book_ID`, `MemberID`, `Deleted_At`) VALUES
(1, 10, '2026-11-04', '2026-11-18', 'Approved', 53, 24, '2026-11-26 11:27:29');

ALTER TABLE `authors`
  ADD PRIMARY KEY (`Author_ID`);

ALTER TABLE `books`
  ADD PRIMARY KEY (`Book_ID`),
  ADD UNIQUE KEY `unique_isbn` (`ISBN`),
  ADD KEY `ForeignKey1` (`Publisher_ID`);

ALTER TABLE `book_author`
  ADD PRIMARY KEY (`Book_ID`,`Author_ID`),
  ADD KEY `ForeignKeyAuthor` (`Author_ID`);

ALTER TABLE `borrowing_records`
  ADD PRIMARY KEY (`Borrow_ID`),
  ADD KEY `ForeignKeyBR1` (`Book_ID`),
  ADD KEY `ForeignKeyBR2` (`Member_ID`);

ALTER TABLE `fines`
  ADD PRIMARY KEY (`Fine_ID`),
  ADD KEY `ForeignKeyFine` (`Borrow_ID`);

ALTER TABLE `members`
  ADD PRIMARY KEY (`member_ID`),
  ADD UNIQUE KEY `unique_email` (`Email`);

ALTER TABLE `publishers`
  ADD PRIMARY KEY (`Publisher_ID`);

ALTER TABLE `reservations`
  ADD PRIMARY KEY (`Reservation_ID`),
  ADD KEY `ForeignKeyRes1` (`Book_ID`),
  ADD KEY `ForeignKeyRes2` (`MemberID`);

ALTER TABLE `reservation_log`
  ADD PRIMARY KEY (`Log_ID`);

ALTER TABLE `authors`
  MODIFY `Author_ID` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

ALTER TABLE `books`
  MODIFY `Book_ID` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

ALTER TABLE `borrowing_records`
  MODIFY `Borrow_ID` int(4) NOT NULL AUTO_INCREMENT;

ALTER TABLE `fines`
  MODIFY `Fine_ID` int(4) NOT NULL AUTO_INCREMENT;

ALTER TABLE `members`
  MODIFY `member_ID` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

ALTER TABLE `publishers`
  MODIFY `Publisher_ID` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

ALTER TABLE `reservations`
  MODIFY `Reservation_ID` int(4) NOT NULL AUTO_INCREMENT;

ALTER TABLE `reservation_log`
  MODIFY `Log_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

ALTER TABLE `books`
  ADD CONSTRAINT `ForeignKey1` FOREIGN KEY (`Publisher_ID`) REFERENCES `publishers` (`Publisher_ID`);

ALTER TABLE `book_author`
  ADD CONSTRAINT `ForeignKeyAuthor` FOREIGN KEY (`Author_ID`) REFERENCES `authors` (`Author_ID`),
  ADD CONSTRAINT `ForeignKeyBooks` FOREIGN KEY (`Book_ID`) REFERENCES `books` (`Book_ID`);

ALTER TABLE `borrowing_records`
  ADD CONSTRAINT `ForeignKeyBR1` FOREIGN KEY (`Book_ID`) REFERENCES `books` (`Book_ID`),
  ADD CONSTRAINT `ForeignKeyBR2` FOREIGN KEY (`Member_ID`) REFERENCES `members` (`member_ID`);

ALTER TABLE `fines`
  ADD CONSTRAINT `ForeignKeyFine` FOREIGN KEY (`Borrow_ID`) REFERENCES `borrowing_records` (`Borrow_ID`);

ALTER TABLE `reservations`
  ADD CONSTRAINT `ForeignKeyRes1` FOREIGN KEY (`Book_ID`) REFERENCES `books` (`Book_ID`),
  ADD CONSTRAINT `ForeignKeyRes2` FOREIGN KEY (`MemberID`) REFERENCES `members` (`member_ID`);

ALTER TABLE `borrowing_records`
  ADD CONSTRAINT `check_due_date`
    CHECK (`Due_Date` >= `Issue_Date`),
  ADD CONSTRAINT `check_return_date`
    CHECK (`Return_Date` >= `Issue_Date`);

ALTER TABLE `reservations`
  ADD CONSTRAINT `check_expire_date`
    CHECK (`Expire_Date` >= `Reservation_Date`);

ALTER TABLE `fines`
  ADD CONSTRAINT `check_fine_amount`
    CHECK (`Fine_Amount` >= 0),
  ADD CONSTRAINT `check_overdue_days`
    CHECK (`Overdue_Days` >= 0),
  ADD CONSTRAINT `check_daily_rate`
    CHECK (`Daily_Fine_Rate` >= 0);

COMMIT;