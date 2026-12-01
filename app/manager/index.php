<?php
// Database Connection
$host = 'localhost';
$db = 'tigpaniid_db';
$user ='root';
$pass = '';
$charset = 'utf8mb4';

$dsn = "mysql:host=$host; dbname=$db; charset=$charset";

$options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES=>false
];


try{
    $pdo = new PDO($dsn,$user,$pass,$options);
}catch(PDOException $e){
    die("Database connection failed" . $e->getMessage());
}

// Session
session_start();

// Determine current section
$section = $_GET['section'] ?? 'agents';

// CRUD Operations
$action = $_GET['action'] ?? '';



// Fetch agents
if($section === 'agents'){
    $stmt = $pdo->query("
        SELECT * 
        FROM agents
        ORDER by agent_id DESC
    ");

    $agents = $stmt->fetchAll();
}

// Create agents
if($section==='agents' && $action==='create'){

    if($_SERVER['REQUEST_METHOD'] === 'POST'){

        $firstName = trim($_POST['agent_first_name'] ?? '');
        $lastName = trim($_POST['agent_last_name'] ?? '');
        $position = trim($_POST['agent_position'] ?? '');
        $contactNumber = trim($_POST['agent_contact_number'] ?? '');
        $email = trim($_POST['agent_email'] ?? '');
        $address = trim($_POST['agent_address'] ?? '');


        if($firstName !== '' && $lastName !=='' && $position !=='' && $contactNumber !=='' && $email !=='' && $address !==''){

            $sql=("
                INSERT INTO agents (
                    agent_first_name,
                    agent_last_name,
                    agent_position,
                    agent_contact_number,
                    agent_email,
                    agent_address
                )
                VALUES (?,?,?,?,?,?)
            ");

            $stmt = $pdo->prepare($sql);

            $stmt->execute([
                $firstName,
                $lastName,
                $position,
                $contactNumber,
                $email,
                $address
            ]);

            header("Location: index.php?section=agents");
            exit;

        }
    }

}

// Update agent
if($section==='agents'&& $action==='update'){
    
    $agentId = (int) ($_GET['id'] ?? 0);

    // Retrieve Agent Information
    $stmt =  $pdo->prepare("
        SELECT *
        FROM agents
        WHERE agent_id =?
    ");

    $stmt->execute([$agentId]);

    $agent = $stmt->fetch();

    // Update agent Info 
    if($_SERVER['REQUEST_METHOD'] === 'POST'){

        $firstName = trim($_POST['agent_first_name'] ?? '');
        $lastName = trim($_POST['agent_last_name'] ?? '');
        $position = trim($_POST['agent_position'] ?? '');
        $contactNumber = trim($_POST['agent_contact_number'] ?? '');
        $email = trim($_POST['agent_email'] ?? '');
        $address = trim($_POST['agent_address'] ?? '');
        $status = trim($_POST['agent_status'] ?? '');

        if($firstName !== '' && $lastName !=='' && $position !=='' && $contactNumber !=='' && $email !=='' && $address !=='' && $status !==''){


            $sql=("
                UPDATE agents SET
                    agent_first_name = ?,
                    agent_last_name = ?,
                    agent_position = ?,
                    agent_contact_number = ?,
                    agent_email = ?,
                    agent_address = ?,
                    agent_status = ?
                WHERE agent_id = ?
            ");

            $stmt = $pdo->prepare($sql);

            $stmt->execute([
                $firstName,
                $lastName,
                $position,
                $contactNumber,
                $email,
                $address,
                $status,
                $agentId
            ]);

            $_SESSION['alert'] = 'agents Updated Successfully';

            header("Location: index.php?section=agents");
            exit;

        }
    }

}


// Fetch books
if ($section === 'books') {

    $stmt = $pdo->query("
        SELECT *
        FROM books
        ORDER BY book_id DESC
    ");

    $books = $stmt->fetchAll();
}



// BOOKS CREATE
if ($section === 'books' && $action === 'create') {

    if ($_SERVER['REQUEST_METHOD'] === 'POST') {

        $title    = trim($_POST['book_title'] ?? '');
        $author   = trim($_POST['book_author'] ?? '');
        $category = trim($_POST['book_category'] ?? '');

        if ($title !== '' && $author !== '' && $category !== '') {

            $stmt = $pdo->prepare("
                INSERT INTO books (
                    book_title,
                    book_author,
                    book_category
                )
                VALUES (?, ?, ?)
            ");

            $stmt->execute([
                $title,
                $author,
                $category
            ]);

            header("Location: index.php?section=books");
            exit;
        }
    }
}

// BOOKS UPDATE
if ($section === 'books' && $action === 'update') {

    $bookId = (int) ($_GET['id'] ?? 0);

    if ($_SERVER['REQUEST_METHOD'] === 'POST') {

        $title    = trim($_POST['book_title'] ?? '');
        $author   = trim($_POST['book_author'] ?? '');
        $category = trim($_POST['book_category'] ?? '');

        $stmt = $pdo->prepare("
            UPDATE books
            SET
                book_title = ?,
                book_author = ?,
                book_category = ?
            WHERE book_id = ?
        ");

        $stmt->execute([
            $title,
            $author,
            $category,
            $bookId
        ]);

        header("Location: index.php?section=books");
        exit;
    }

    $stmt = $pdo->prepare("
        SELECT *
        FROM books
        WHERE book_id = ?
    ");

    $stmt->execute([$bookId]);

    $book = $stmt->fetch();

    if (!$book) {
        die("Book not found.");
    }
}

// Fetch Borrow Records
if($section === 'borrow'){

    // Fetch Agents for borrow form
    $stmt=$pdo->query("
        SELECT
            agent_id,
            agent_first_name,
            agent_last_name
        FROM agents
        ORDER BY agent_last_name,agent_first_name
    ");

    $agents  =  $stmt->fetchAll();

    // Fetch Books for borrow form
    $stmt=$pdo->query("
        SELECT
            book_id,
            book_title,
            book_author
        FROM books
        ORDER By book_title
    ");

    $books = $stmt->fetchAll();

    $stmt = $pdo->query("
        SELECT
            borrow.borrow_id,
            borrow.borrow_date,
            borrow.borrow_return_date,

            agents.agent_first_name,
            agents.agent_last_name,

            books.book_title,
            books.book_author

        FROM borrow

        INNER JOIN agents
            ON borrow.agent_id = agents.agent_id

        INNER JOIN books
            ON borrow.book_id = books.book_id

        ORDER BY borrow.borrow_id DESC
    ");

    $borrowRecords = $stmt->fetchAll();
}

// Borrow a book
if($section==='borrow' && $action==="create"){

    if($_SERVER['REQUEST_METHOD'] === 'POST'){
        
        $agentId = (int)($_POST['agent_id'] ?? 0);
        $bookId = (int)($_POST['book_id'] ?? 0);

        if($agentId > 0  && $bookId >0){

            // Check if agent has an unreturned book
            $stmt = $pdo->prepare("
                SELECT borrow_id
                FROM borrow
                WHERE  agent_id=?
                    AND borrow_return_date is NULL
                LIMIT 1
            ");

            $stmt->execute([$agentId]);
            $agentBorrow = $stmt->fetch();

            if($agentBorrow){
                $_SESSION['alert'] = 'This agent cannot borrow another book because a previous book has not been returned';
            } else {

                // Check if book is already returned
                $stmt = $pdo->prepare("
                    SELECT borrow_id
                    FROM borrow
                    WHERE book_id=?
                        AND borrow_return_date is NULL
                    LIMIT 1
                ");

                $stmt->execute([$bookId]);
                $bookBorrow = $stmt->fetch();

                if($bookBorrow){
                    $_SESSION['alert'] = 'This book cannot be borrowed because it has not been returned';
                }else{

                    // Create borrow record finally 
                    $stmt = $pdo->prepare("
                        INSERT INTO borrow(
                            agent_id,
                            book_id
                        )
                        VALUES(?,?)
                    ");

                    $stmt->execute([
                        $agentId,
                        $bookId
                    ]);

                    $_SESSION['alert'] = 'Book borrowed successfully';
                }
            }

            header("Location: index.php?section=borrow");
            exit;
        }

    }

}

// Return a book
if($section==='borrow' && $action==='return'){
    $borrowId = (int) ($_GET['id'] ??0);

    $stmt = $pdo->prepare("
        UPDATE borrow
        SET borrow_return_date = CURRENT_TIMESTAMP
        WHERE borrow_id = ?
    ");

    $stmt->execute([$borrowId]);

    $_SESSION['alert'] = "Book returned successfully.";

    header("Location: index.php?section=borrow");
    exit;
}

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Library System</title>
</head>
<body>
    <h1>Simple Library System</h1>
    <a href="../auth/signout.php">Sign Out</a>
    <nav>
        <a href="index.php?section=agents">Agents</a>
        <a href="index.php?section=books">Books</a>
        <a href="index.php?section=borrow">Borrow</a>
    </nav>
    <hr>
    <?php if($section==='agents'): ?>
        <h1>Agents</h1>
        <p>
            <a href="index.php?section=agents&action=create">
                Add Agent
            </a>
        </p>

        <?php if($action==='create'): ?>

            <h2>Add Agent</h2>

            <form method="POST">
                <p><label>First Name</label><br><input type="text" name="agent_first_name" required /></p>
                <p><label>Last Name</label><br><input type="text" name="agent_last_name" required /></p>
                <p><label>Position</label><br><input type="text" name="agent_position" required /></p>
                <p><label>Contact Number</label><br><input type="text" name="agent_contact_number" required /></p>
                <p><label>Email</label><br><input type="email" name="agent_email" required /></p>
                <p><label>Address</label><br><input type="text" name="agent_address" required /></p>

                <button type="submit">
                    Save
                </button>

                <a href="index.php?section=agents">
                    Cancel
                </a>
            </form>

        <?php elseif($action==='update'): ?>

            <h2>Update Agent</h2>

            <form method="POST">
                <p><label>First Name</label><br><input type="text" name="agent_first_name" value="<?= htmlspecialchars($agent['agent_first_name']) ?>" required /></p>
                <p><label>Last Name</label><br><input type="text" name="agent_last_name" value="<?= htmlspecialchars($agent['agent_last_name']) ?>" required /></p>
                <p><label>Position</label><br><input type="text" name="agent_position" value="<?= htmlspecialchars($agent['agent_position']) ?>" required /></p>
                <p><label>Contact Number</label><br><input type="text" name="agent_contact_number" value="<?= htmlspecialchars($agent['agent_contact_number']) ?>" required /></p>
                <p><label>Email</label><br><input type="email" name="agent_email" value="<?= htmlspecialchars($agent['agent_email']) ?>" required /></p>
                <p><label>Address</label><br><input type="text" name="agent_address" value="<?= htmlspecialchars($agent['agent_address']) ?>" required /></p>
                <p><label>Status</label><br><select name="agent_status" required><option value="available">available</option><option value="assigned">assigned</option><option value="on_leave">on_leave</option><option value="inactive">inactive</option></select></p>

                <button type="submit">
                    Update
                </button>

                <a href="index.php?section=agents">
                    Cancel
                </a>
            </form>

        <?php else: ?>

        <table border="1" cellpadding="8">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>First Name</th>
                        <th>Last Name</th>
                        <th>Position</th>
                        <th>Contact</th>
                        <th>Email</th>
                        <th>Address</th>
                        <th>Status</th>
                        <th>Created At</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach($agents as $agent): ?>
                        <tr>
                            <td><?= htmlspecialchars($agent['agent_id']) ?></td>
                            <td><?= htmlspecialchars($agent['agent_first_name']) ?></td>
                            <td><?= htmlspecialchars($agent['agent_last_name']) ?></td>
                            <td><?= htmlspecialchars($agent['agent_position']) ?></td>
                            <td><?= htmlspecialchars($agent['agent_contact_number']) ?></td>
                            <td><?= htmlspecialchars($agent['agent_email']) ?></td>
                            <td><?= htmlspecialchars($agent['agent_address']) ?></td>
                            <td><?= htmlspecialchars($agent['agent_status']) ?></td>
                            <td><?= htmlspecialchars($agent['agent_created_at']) ?></td>
                            <td>
                                <a href="index.php?section=agents&action=update&id=<?= $agent['agent_id'] ?>">Edit</a>
                                |
                                <a>Delete</a>
                            </td>
                        </tr>
                    <?php endforeach?>
                </tbody>
            </table>

        <?php endif; ?>

    
    <?php endif; ?>

    <?php if($section==='books'): ?>

            <h2>Books</h2>
            <p>
                <a href="index.php?section=books&action=create">
                    Add Book
                </a>
            </p>

            <?php if ($action === 'create'): ?>

                <h3>Add Book</h3>

                <form method="POST">

                    <p>
                        <label>Title:</label><br>
                        <input
                            type="text"
                            name="book_title"
                            required
                        >
                    </p>

                    <p>
                        <label>Author:</label><br>
                        <input
                            type="text"
                            name="book_author"
                            required
                        >
                    </p>

                    <p>
                        <label>Category:</label><br>
                        <input
                            type="text"
                            name="book_category"
                            required
                        >
                    </p>

                    <button type="submit">
                        Save
                    </button>

                    <a href="index.php?section=books">
                        Cancel
                    </a>

                </form>

            <?php elseif ($action === 'update'): ?>

                <h3>Update Book</h3>

                <form method="POST">

                    <p>
                        <label>Title:</label><br>
                        <input
                            type="text"
                            name="book_title"
                            value="<?= htmlspecialchars($book['book_title']) ?>"
                            required
                        >
                    </p>

                    <p>
                        <label>Author:</label><br>
                        <input
                            type="text"
                            name="book_author"
                            value="<?= htmlspecialchars($book['book_author']) ?>"
                            required
                        >
                    </p>

                    <p>
                        <label>Category:</label><br>
                        <input
                            type="text"
                            name="book_category"
                            value="<?= htmlspecialchars($book['book_category']) ?>"
                            required
                        >
                    </p>

                    <button type="submit">
                        Update
                    </button>

                    <a href="index.php?section=books">
                        Cancel
                    </a>

                </form>

            <?php else: ?>

                <table border="1" cellpadding="8">

                    <thead>

                        <tr>
                            <th>ID</th>
                            <th>Title</th>
                            <th>Author</th>
                            <th>Category</th>
                            <th>Created At</th>
                            <th>Actions</th>
                        </tr>

                    </thead>

                    <tbody>

                        <?php foreach ($books as $book): ?>

                            <tr>

                                <td>
                                    <?= htmlspecialchars($book['book_id']) ?>
                                </td>

                                <td>
                                    <?= htmlspecialchars($book['book_title']) ?>
                                </td>

                                <td>
                                    <?= htmlspecialchars($book['book_author']) ?>
                                </td>

                                <td>
                                    <?= htmlspecialchars($book['book_category']) ?>
                                </td>

                                <td>
                                    <?= htmlspecialchars($book['book_created_at']) ?>
                                </td>

                                <td>

                                    <a href="index.php?section=books&action=update&id=<?= $book['book_id'] ?>">
                                        Edit
                                    </a>

                                    |

                                    <a
                                        href="index.php?section=books&action=delete&id=<?= $book['book_id'] ?>"
                                        onclick="return confirm('Delete this book?');"
                                    >
                                        Delete
                                    </a>

                                </td>

                            </tr>

                        <?php endforeach; ?>

                    </tbody>

                </table>

            <?php endif; ?>


    <?php endif; ?>

    <?php if($section==='borrow'): ?>
        <h1>Borrow</h1>
        <p>
            <a href="index.php?section=borrow&action=create">
                Borrow a Book  
            </a>
        </p>

        <?php if($action==='create'):?>
            <h3>Borrow a Book</h3>

            <form method="POST">

                <label>Agent</label>
                <br>
                <select name=agent_id required>
                    <option value="">
                        -- Select Agent--
                    </option>
                    <?php foreach($agents as $agent): ?>
                        <option value="<?= $agent['agent_id']?> ">
                            <?= htmlspecialchars(
                                $agent['agent_first_name']
                                .' '.
                                $agent['agent_last_name']
                            )?>
                        </option>
                    <?php endforeach; ?>
                </select>

                <br>
                <br>

                <label>Book</label>
                <br>
                <select name=book_id required>
                    <option value="">
                        -- Select Book--
                    </option>
                    <?php foreach($books as $book): ?>
                        <option value="<?= $book['book_id']?> ">
                            <?= htmlspecialchars(
                                $book['book_title']
                                .'-'.
                                $book['book_author']
                            )?>
                        </option>
                    <?php endforeach; ?>
                </select>
                
                <br>
                <button type="submit">
                    Borrow
                </button

                <a href="index.php?section=borrow">
                    Cancel
                </a
            </form>



        <?php else: ?>

        <table border="1" cellpadding="8">

            <thead>

                <tr>
                    <th>ID</th>
                    <th>Agent</th>
                    <th>Book</th>
                    <th>Borrow Date</th>
                    <th>Return Date</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>

            </thead>


            <tbody>

                <?php foreach ($borrowRecords as $borrow): ?>

                    <tr>

                        <td>
                            <?= htmlspecialchars($borrow['borrow_id']) ?>
                        </td>

                        <td>

                            <?= htmlspecialchars(
                                $borrow['agent_first_name']
                                . ' '
                                . $borrow['agent_last_name']
                            ) ?>

                        </td>

                        <td>

                            <?= htmlspecialchars(
                                $borrow['book_title']
                            ) ?>

                            -
                            <?= htmlspecialchars(
                                $borrow['book_author']
                            ) ?>

                        </td>

                        <td>
                            <?= htmlspecialchars($borrow['borrow_date']) ?>
                        </td>

                        <td>

                            <?php if ($borrow['borrow_return_date']): ?>

                                <?= htmlspecialchars(
                                    $borrow['borrow_return_date']
                                ) ?>

                            <?php else: ?>

                                Not returned

                            <?php endif; ?>

                        </td>

                        <td>

                            <?php if ($borrow['borrow_return_date']): ?>

                                Returned

                            <?php else: ?>

                                Borrowed

                            <?php endif; ?>

                        </td>

                        <td>

                            <?php if (!$borrow['borrow_return_date']): ?>

                                <a
                                    href="index.php?section=borrow&action=return&id=<?= $borrow['borrow_id'] ?>"
                                    onclick="return confirm('Mark this book as returned?');"
                                >
                                    Return
                                </a>

                            <?php endif; ?>

                        </td>

                    </tr>

                <?php endforeach; ?>

            </tbody>

        </table>
        <?php endif;?>


    <?php endif; ?>
    
</body>

<?php if (isset($_SESSION['alert'])): ?>

    <script>
        alert(<?=json_encode($_SESSION['alert'])?>);
    </script>

    <?php unset($_SESSION['alert']); ?>

<?php endif; ?>
</html>
