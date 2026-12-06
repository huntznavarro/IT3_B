<?php
// Database Connection
$host = 'localhost';
$db = 'tigpaniid_db';
$user = 'root';
$pass = '';
$charset = 'utf8mb4';

$dsn = "mysql:host=$host; dbname=$db; charset=$charset";

$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

try {
    $pdo = new PDO($dsn, $user, $pass, $options);
} catch (PDOException $e) {
    die("Database connection failed" . $e->getMessage());
}

// Session
session_start();

// Determine current section
$section = $_GET['section'] ?? 'agents';

// CRUD Operations
$action = $_GET['action'] ?? '';


// Agents

// Fetch agents
if ($section === 'agents') {
    $stmt = $pdo->query("
        SELECT *
        FROM agents
        ORDER BY agent_id DESC
    ");

    $agents = $stmt->fetchAll();
}

// Create Agent
if ($section === 'agents' && $action === 'create') {

    if ($_SERVER['REQUEST_METHOD'] === 'POST') {

        $firstName     = trim($_POST['agent_first_name'] ?? '');
        $lastName      = trim($_POST['agent_last_name'] ?? '');
        $position      = trim($_POST['agent_position'] ?? '');
        $contactNumber = trim($_POST['agent_contact_number'] ?? '');
        $email         = trim($_POST['agent_email'] ?? '');
        $address       = trim($_POST['agent_address'] ?? '');

        if ($firstName !== '' && $lastName !== '' && $position !== '' && $contactNumber !== '' && $email !== '' && $address !== '') {

            $stmt = $pdo->prepare("
                INSERT INTO agents (
                    agent_code,
                    agent_first_name,
                    agent_last_name,
                    agent_position,
                    agent_contact_number,
                    agent_email,
                    agent_address
                )
                VALUES (?, ?, ?, ?, ?, ?, ?)
            ");

            $stmt->execute([
                'AGT-' . strtoupper(substr(uniqid(), -6)),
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

// Update Agent
if ($section === 'agents' && $action === 'update') {

    $agentId = (int) ($_GET['id'] ?? 0);

    // Retrieve Agent Information
    $stmt = $pdo->prepare("
        SELECT *
        FROM agents
        WHERE agent_id = ?
    ");

    $stmt->execute([$agentId]);
    $agent = $stmt->fetch();

    // Update Agent Info
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {

        $firstName     = trim($_POST['agent_first_name'] ?? '');
        $lastName      = trim($_POST['agent_last_name'] ?? '');
        $position      = trim($_POST['agent_position'] ?? '');
        $contactNumber = trim($_POST['agent_contact_number'] ?? '');
        $email         = trim($_POST['agent_email'] ?? '');
        $address       = trim($_POST['agent_address'] ?? '');
        $status        = trim($_POST['agent_status'] ?? '');

        if ($firstName !== '' && $lastName !== '' && $position !== '' && $contactNumber !== '' && $email !== '' && $address !== '' && $status !== '') {

            $stmt = $pdo->prepare("
                UPDATE agents
                SET
                    agent_first_name = ?,
                    agent_last_name = ?,
                    agent_position = ?,
                    agent_contact_number = ?,
                    agent_email = ?,
                    agent_address = ?,
                    agent_status = ?
                WHERE agent_id = ?
            ");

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

            header("Location: index.php?section=agents");
            exit;
        }
    }
}

// Baranggay
if ($section === 'baranggay') {
    $stmt = $pdo->query("
        SELECT *
        FROM baranggay
        ORDER BY baranggay_id DESC
    ");

    $baranggays = $stmt->fetchAll();
}

// Create Baranggay
if ($section === 'baranggay' && $action === 'create' && $_SERVER['REQUEST_METHOD'] === 'POST') {

    $name     = trim($_POST['baranggay_name'] ?? '');
    $location = trim($_POST['baranggay_location'] ?? '');
    $area     = trim($_POST['area_description'] ?? '');
    $captain  = trim($_POST['baranggay_captain'] ?? '');
    $contact  = trim($_POST['baranggay_contact_number'] ?? '');

    if ($name !== '' && $location !== '' && $area !== '') {

        $stmt = $pdo->prepare("
            INSERT INTO baranggay (
                baranggay_name,
                baranggay_location,
                area_description,
                baranggay_captain,
                baranggay_contact_number
            )
            VALUES (?, ?, ?, ?, ?)
        ");

        $stmt->execute([
            $name,
            $location,
            $area,
            $captain,
            $contact
        ]);

        header("Location: index.php?section=baranggay");
        exit;
    }
}

// Update Baranggay
if ($section === 'baranggay' && $action === 'update') {

    $id = (int) ($_GET['id'] ?? 0);

    $stmt = $pdo->prepare("
        SELECT *
        FROM baranggay
        WHERE baranggay_id = ?
    ");

    $stmt->execute([$id]);
    $baranggay = $stmt->fetch();

    if ($_SERVER['REQUEST_METHOD'] === 'POST') {

        $name     = trim($_POST['baranggay_name'] ?? '');
        $location = trim($_POST['baranggay_location'] ?? '');
        $area     = trim($_POST['area_description'] ?? '');
        $captain  = trim($_POST['baranggay_captain'] ?? '');
        $contact  = trim($_POST['baranggay_contact_number'] ?? '');

        if ($name !== '' && $location !== '' && $area !== '') {

            $stmt = $pdo->prepare("
                UPDATE baranggay
                SET
                    baranggay_name = ?,
                    baranggay_location = ?,
                    area_description = ?,
                    baranggay_captain = ?,
                    baranggay_contact_number = ?
                WHERE baranggay_id = ?
            ");

            $stmt->execute([
                $name,
                $location,
                $area,
                $captain,
                $contact,
                $id
            ]);

            header("Location: index.php?section=baranggay");
            exit;
        }
    }
}

// Delete Baranggay
if ($section === 'baranggay' && $action === 'delete') {
    $id = (int) ($_GET['id'] ?? 0);

    $pdo->prepare("
        DELETE FROM baranggay
        WHERE baranggay_id = ?
    ")->execute([$id]);

    header("Location: index.php?section=baranggay");
    exit;
}



// Assignments
if ($section === 'assignments') {
    $stmt = $pdo->query("
        SELECT
            a.*,
            ag.agent_first_name,
            ag.agent_last_name,
            b.baranggay_name
        FROM assignments a
        INNER JOIN agents ag
            ON a.agent_id = ag.agent_id
        INNER JOIN baranggay b
            ON a.baranggay_id = b.baranggay_id
        ORDER BY a.assignment_id DESC
    ");

    $assignments = $stmt->fetchAll();

    // Fetch agents for assignment form
    $stmt = $pdo->query("
        SELECT
            agent_id,
            agent_first_name,
            agent_last_name,
            agent_status
        FROM agents
        ORDER BY agent_last_name
    ");

    $availableAgents = $stmt->fetchAll();

    // Fetch barangays for assignment form
    $stmt = $pdo->query("
        SELECT
            baranggay_id,
            baranggay_name
        FROM baranggay
        ORDER BY baranggay_name
    ");

    $barangayList = $stmt->fetchAll();
}

// Create Assignment
if ($section === 'assignments' && $action === 'create' && $_SERVER['REQUEST_METHOD'] === 'POST') {

    $agentId    = (int) ($_POST['agent_id'] ?? 0);
    $barangayId = (int) ($_POST['barangay_id'] ?? 0);
    $shift      = trim($_POST['shift_name'] ?? 'whole_day');
    $assignmentDate    = trim($_POST['assignment_date'] ?? '');
    $assignmentEndDate = trim($_POST['assignment_end_date'] ?? '');

    if ($assignmentDate === '') {
        $assignmentDate = date('Y-m-d H:i:s');
    }

    if ($agentId > 0 && $barangayId > 0) {

        // Re-check agent status on the server
        $stmt = $pdo->prepare("
            SELECT agent_status
            FROM agents
            WHERE agent_id = ?
        ");
        $stmt->execute([$agentId]);
        $agentRow = $stmt->fetch();

        if (!$agentRow || $agentRow['agent_status'] !== 'available') {
            $_SESSION['alert'] = 'This agent is still on mission and cannot be assigned again.';
            header("Location: index.php?section=assignments&action=create");
            exit;
        }

        $stmt = $pdo->prepare("
            INSERT INTO assignments (
                agent_id,
                baranggay_id,
                shift_name,
                assignment_date,
                assignment_end_date
            )
            VALUES (?, ?, ?, ?, ?)
        ");

        $stmt->execute([
            $agentId,
            $barangayId,
            $shift,
            $assignmentDate,
            $assignmentEndDate !== '' ? $assignmentEndDate : null
        ]);

        $pdo->prepare("
            UPDATE agents
            SET agent_status = 'assigned'
            WHERE agent_id = ?
        ")->execute([$agentId]);

        header("Location: index.php?section=assignments");
        exit;
    }
}

// Update Assignment
if ($section === 'assignments' && $action === 'update') {

    $id = (int) ($_GET['id'] ?? 0);

    $stmt = $pdo->prepare("
        SELECT *
        FROM assignments
        WHERE assignment_id = ?
    ");
    $stmt->execute([$id]);
    $assignment = $stmt->fetch();

    if ($_SERVER['REQUEST_METHOD'] === 'POST') {

        $agentId           = (int) ($_POST['agent_id'] ?? 0);
        $barangayId        = (int) ($_POST['barangay_id'] ?? 0);
        $shift             = trim($_POST['shift_name'] ?? 'whole_day');
        $assignmentDate    = trim($_POST['assignment_date'] ?? '');
        $assignmentEndDate = trim($_POST['assignment_end_date'] ?? '');

        if ($agentId > 0 && $barangayId > 0) {

            $stmt = $pdo->prepare("
                UPDATE assignments
                SET
                    agent_id = ?,
                    baranggay_id = ?,
                    shift_name = ?,
                    assignment_date = ?,
                    assignment_end_date = ?
                WHERE assignment_id = ?
            ");

            $stmt->execute([
                $agentId,
                $barangayId,
                $shift,
                $assignmentDate,
                $assignmentEndDate !== '' ? $assignmentEndDate : null,
                $id
            ]);

            header("Location: index.php?section=assignments");
            exit;
        }
    }
}

// Done Assignment
if ($section === 'assignments' && $action === 'done') {

    $id = (int) ($_GET['id'] ?? 0);

    $stmt = $pdo->prepare("
        SELECT agent_id
        FROM assignments
        WHERE assignment_id = ?
    ");

    $stmt->execute([$id]);
    $row = $stmt->fetch();

    if ($row) {
        $pdo->prepare("
            UPDATE assignments
            SET
                assignment_status = 'completed',
                assignment_end_date = CURRENT_TIMESTAMP
            WHERE assignment_id = ?
        ")->execute([$id]);

        $pdo->prepare("
            UPDATE agents
            SET agent_status = 'available'
            WHERE agent_id = ?
        ")->execute([$row['agent_id']]);

        // Reflect to agent's accomplishments
        $pdo->prepare("
            INSERT INTO accomplishments (agent_id, assignment_id, accomplishment_description)
            VALUES (?, ?, ?)
        ")->execute([
            $row['agent_id'],
            $id,
            'Completed assignment #' . $id
        ]);
    }

    header("Location: index.php?section=assignments");
    exit;
}


?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agent Designation System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
</head>
<body>
    <div class="container-fluid">
        <header class="bg-primary text-white py-3 mb-4">
            <div class="container d-flex justify-content-between align-items-center">
                <h1 class="h4 mb-0">Agent Designation System</h1>
                <a href="../auth/signout.php" class="btn btn-light btn-sm">Sign Out</a>
            </div>
        </header>

        <nav class="nav nav-pills mb-4" role="tablist">
            <a class="nav-link <?= $section === 'agents' ? 'active' : '' ?>" href="index.php?section=agents"><i class="bi bi-people me-1"></i>Agents</a>
            <a class="nav-link <?= $section === 'baranggay' ? 'active' : '' ?>" href="index.php?section=baranggay"><i class="bi bi-geo-alt me-1"></i>Baranggay</a>
            <a class="nav-link <?= $section === 'assignments' ? 'active' : '' ?>" href="index.php?section=assignments"><i class="bi bi-calendar-check me-1"></i>Assignments</a>
        </nav>

    <?php if ($section === 'agents'): ?>

        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2>Agents</h2>
            <a href="index.php?section=agents&action=create" class="btn btn-primary">
                <i class="bi bi-plus-lg me-1"></i>Add Agent
            </a>
        </div>

        <?php if ($action === 'create'): ?>

            <div class="card mb-4">
                <div class="card-header">
                    <h3 class="h5 mb-0">Add Agent</h3>
                </div>
                <div class="card-body">
                    <form method="POST">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">First Name</label>
                                <input type="text" name="agent_first_name" class="form-control" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Last Name</label>
                                <input type="text" name="agent_last_name" class="form-control" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Position</label>
                                <input type="text" name="agent_position" class="form-control" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Contact Number</label>
                                <input type="text" name="agent_contact_number" class="form-control" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Email</label>
                                <input type="email" name="agent_email" class="form-control" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Address</label>
                                <input type="text" name="agent_address" class="form-control" required>
                            </div>
                        </div>
                        <div class="mt-3">
                            <button type="submit" class="btn btn-success me-2">Save</button>
                            <a href="index.php?section=agents" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>

        <?php elseif ($action === 'update'): ?>

            <div class="card mb-4">
                <div class="card-header">
                    <h3 class="h5 mb-0">Update Agent</h3>
                </div>
                <div class="card-body">
                    <form method="POST">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">First Name</label>
                                <input type="text" name="agent_first_name" class="form-control" value="<?= htmlspecialchars($agent['agent_first_name']) ?>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Last Name</label>
                                <input type="text" name="agent_last_name" class="form-control" value="<?= htmlspecialchars($agent['agent_last_name']) ?>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Position</label>
                                <input type="text" name="agent_position" class="form-control" value="<?= htmlspecialchars($agent['agent_position']) ?>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Contact Number</label>
                                <input type="text" name="agent_contact_number" class="form-control" value="<?= htmlspecialchars($agent['agent_contact_number']) ?>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Email</label>
                                <input type="email" name="agent_email" class="form-control" value="<?= htmlspecialchars($agent['agent_email']) ?>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Address</label>
                                <input type="text" name="agent_address" class="form-control" value="<?= htmlspecialchars($agent['agent_address']) ?>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Status</label>
                                <select name="agent_status" class="form-select" required>
                                    <option value="available" <?= $agent['agent_status'] === 'available' ? 'selected' : '' ?>>Available</option>
                                    <option value="assigned" <?= $agent['agent_status'] === 'assigned' ? 'selected' : '' ?>>Assigned</option>
                                    <option value="on_leave" <?= $agent['agent_status'] === 'on_leave' ? 'selected' : '' ?>>On Leave</option>
                                    <option value="inactive" <?= $agent['agent_status'] === 'inactive' ? 'selected' : '' ?>>Inactive</option>
                                </select>
                            </div>
                        </div>
                        <div class="mt-3">
                            <button type="submit" class="btn btn-primary me-2">Update</button>
                            <a href="index.php?section=agents" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>

        <?php else: ?>

            <div class="card">
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-striped table-hover mb-0">
                            <thead class="table-light">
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
                                    <th class="text-center">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach ($agents as $agent): ?>
                                    <tr>
                                        <td><?= htmlspecialchars($agent['agent_id']) ?></td>
                                        <td><?= htmlspecialchars($agent['agent_first_name']) ?></td>
                                        <td><?= htmlspecialchars($agent['agent_last_name']) ?></td>
                                        <td><?= htmlspecialchars($agent['agent_position']) ?></td>
                                        <td><?= htmlspecialchars($agent['agent_contact_number']) ?></td>
                                        <td><?= htmlspecialchars($agent['agent_email']) ?></td>
                                        <td><?= htmlspecialchars($agent['agent_address']) ?></td>
                                        <td>
                                            <span class="badge bg-<?= 
                                                $agent['agent_status'] === 'available' ? 'success' : 
                                                ($agent['agent_status'] === 'assigned' ? 'primary' : 
                                                ($agent['agent_status'] === 'on_leave' ? 'warning text-dark' : 'secondary')) 
                                            ?>">
                                                <?= htmlspecialchars($agent['agent_status']) ?>
                                            </span>
                                        </td>
                                        <td><?= htmlspecialchars($agent['agent_created_at']) ?></td>
                                        <td class="text-center">
                                            <a href="index.php?section=agents&action=update&id=<?= $agent['agent_id'] ?>" class="btn btn-sm btn-outline-primary">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                        </td>
                                    </tr>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                    <?php if (empty($agents)): ?>
                        <div class="text-center py-4 text-muted">No agents found.</div>
                    <?php endif; ?>
                </div>
            </div>

        <?php endif; ?>

    <?php endif; ?>
    <?php if ($section === 'baranggay'): ?>

        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2>Baranggay</h2>
            <a href="index.php?section=baranggay&action=create" class="btn btn-primary">
                <i class="bi bi-plus-lg me-1"></i>Add Baranggay
            </a>
        </div>

        <?php if ($action === 'create'): ?>

            <div class="card mb-4">
                <div class="card-header">
                    <h3 class="h5 mb-0">Add Baranggay</h3>
                </div>
                <div class="card-body">
                    <form method="POST">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Name</label>
                                <input type="text" name="baranggay_name" class="form-control" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Location</label>
                                <input type="text" name="baranggay_location" class="form-control" required>
                            </div>
                            <div class="col-12">
                                <label class="form-label">Area Description</label>
                                <input type="text" name="area_description" class="form-control" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Captain</label>
                                <input type="text" name="baranggay_captain" class="form-control">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Contact Number</label>
                                <input type="text" name="baranggay_contact_number" class="form-control">
                            </div>
                        </div>
                        <div class="mt-3">
                            <button type="submit" class="btn btn-success me-2">Save</button>
                            <a href="index.php?section=baranggay" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>

        <?php elseif ($action === 'update'): ?>

            <?php
            $id = (int) ($_GET['id'] ?? 0);
            $stmt = $pdo->prepare("
                SELECT *
                FROM baranggay
                WHERE baranggay_id = ?
            ");
            $stmt->execute([$id]);
            $baranggay = $stmt->fetch();
            ?>

            <div class="card mb-4">
                <div class="card-header">
                    <h3 class="h5 mb-0">Update Baranggay</h3>
                </div>
                <div class="card-body">
                    <form method="POST">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Name</label>
                                <input type="text" name="baranggay_name" class="form-control" value="<?= htmlspecialchars($baranggay['baranggay_name']) ?>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Location</label>
                                <input type="text" name="baranggay_location" class="form-control" value="<?= htmlspecialchars($baranggay['baranggay_location']) ?>" required>
                            </div>
                            <div class="col-12">
                                <label class="form-label">Area Description</label>
                                <input type="text" name="area_description" class="form-control" value="<?= htmlspecialchars($baranggay['area_description']) ?>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Captain</label>
                                <input type="text" name="baranggay_captain" class="form-control" value="<?= htmlspecialchars($baranggay['baranggay_captain']) ?>">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Contact Number</label>
                                <input type="text" name="baranggay_contact_number" class="form-control" value="<?= htmlspecialchars($baranggay['baranggay_contact_number']) ?>">
                            </div>
                        </div>
                        <div class="mt-3">
                            <button type="submit" class="btn btn-primary me-2">Update</button>
                            <a href="index.php?section=baranggay" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>

        <?php else: ?>

            <div class="card">
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-striped table-hover mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Location</th>
                                    <th>Area</th>
                                    <th>Captain</th>
                                    <th>Contact</th>
                                    <th>Created At</th>
                                    <th class="text-center">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach (($baranggays ?? []) as $bg): ?>
                                    <tr>
                                        <td><?= htmlspecialchars($bg['baranggay_id']) ?></td>
                                        <td><?= htmlspecialchars($bg['baranggay_name']) ?></td>
                                        <td><?= htmlspecialchars($bg['baranggay_location']) ?></td>
                                        <td><?= htmlspecialchars($bg['area_description']) ?></td>
                                        <td><?= htmlspecialchars($bg['baranggay_captain']) ?></td>
                                        <td><?= htmlspecialchars($bg['baranggay_contact_number']) ?></td>
                                        <td><?= htmlspecialchars($bg['baranggay_created_at']) ?></td>
                                        <td class="text-center">
                                            <a href="index.php?section=baranggay&action=update&id=<?= $bg['baranggay_id'] ?>" class="btn btn-sm btn-outline-primary me-1">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <a href="index.php?section=baranggay&action=delete&id=<?= $bg['baranggay_id'] ?>" class="btn btn-sm btn-outline-danger" onclick="return confirm('Delete?');">
                                                <i class="bi bi-trash"></i>
                                            </a>
                                        </td>
                                    </tr>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                    <?php if (empty($baranggays ?? [])): ?>
                        <div class="text-center py-4 text-muted">No barangays found.</div>
                    <?php endif; ?>
                </div>
            </div>

        <?php endif; ?>
    <?php endif; ?>
    <?php if ($section === 'assignments'): ?>

        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2>Assignments</h2>
            <a href="index.php?section=assignments&action=create" class="btn btn-primary">
                <i class="bi bi-plus-lg me-1"></i>Assign Agent
            </a>
        </div>

        <?php if ($action === 'create'): ?>

            <div class="card mb-4">
                <div class="card-header">
                    <h3 class="h5 mb-0">Assign Agent</h3>
                </div>
                <div class="card-body">
                    <form method="POST" id="assignForm">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Agent</label>
                                <select name="agent_id" class="form-select" required>
                                    <?php foreach (($availableAgents ?? []) as $a): ?>
                                        <option value="<?= $a['agent_id'] ?>" data-status="<?= htmlspecialchars($a['agent_status']) ?>">
                                            <?= htmlspecialchars($a['agent_first_name'] . ' ' . $a['agent_last_name']) ?>
                                            <?php if ($a['agent_status'] !== 'available'): ?>
                                                (<?= htmlspecialchars($a['agent_status']) ?>)
                                            <?php endif; ?>
                                        </option>
                                    <?php endforeach; ?>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Barangay</label>
                                <select name="barangay_id" class="form-select" required>
                                    <?php foreach (($barangayList ?? []) as $b): ?>
                                        <option value="<?= $b['baranggay_id'] ?>">
                                            <?= htmlspecialchars($b['baranggay_name']) ?>
                                        </option>
                                    <?php endforeach; ?>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Shift</label>
                                <select name="shift_name" class="form-select">
                                    <option value="whole_day">Whole Day</option>
                                    <option value="morning">Morning</option>
                                    <option value="afternoon">Afternoon</option>
                                    <option value="night">Night</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Assignment Date</label>
                                <input type="datetime-local" name="assignment_date" class="form-control" value="<?= date('Y-m-d\TH:i') ?>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Assignment End Date</label>
                                <input type="datetime-local" name="assignment_end_date" class="form-control">
                            </div>
                        </div>
                        <div class="mt-3">
                            <button type="submit" class="btn btn-success me-2">Assign</button>
                            <a href="index.php?section=assignments" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>

        <?php elseif ($action === 'update'): ?>

            <div class="card mb-4">
                <div class="card-header">
                    <h3 class="h5 mb-0">Edit Assignment</h3>
                </div>
                <div class="card-body">
                    <form method="POST">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Agent</label>
                                <select name="agent_id" class="form-select" required>
                                    <?php foreach (($availableAgents ?? []) as $a): ?>
                                        <option value="<?= $a['agent_id'] ?>" <?= $a['agent_id'] == $assignment['agent_id'] ? 'selected' : '' ?>>
                                            <?= htmlspecialchars($a['agent_first_name'] . ' ' . $a['agent_last_name']) ?>
                                        </option>
                                    <?php endforeach; ?>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Barangay</label>
                                <select name="barangay_id" class="form-select" required>
                                    <?php foreach (($barangayList ?? []) as $b): ?>
                                        <option value="<?= $b['baranggay_id'] ?>" <?= $b['baranggay_id'] == $assignment['baranggay_id'] ? 'selected' : '' ?>>
                                            <?= htmlspecialchars($b['baranggay_name']) ?>
                                        </option>
                                    <?php endforeach; ?>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Shift</label>
                                <select name="shift_name" class="form-select">
                                    <?php foreach (['whole_day', 'morning', 'afternoon', 'night'] as $s): ?>
                                        <option value="<?= $s ?>" <?= $s === $assignment['shift_name'] ? 'selected' : '' ?>><?= ucfirst(str_replace('_', ' ', $s)) ?></option>
                                    <?php endforeach; ?>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Assignment Date</label>
                                <input type="date" name="assignment_date" class="form-control" value="<?= date('Y-m-d', strtotime($assignment['assignment_date'])) ?>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Assignment End Date</label>
                                <input type="date" name="assignment_end_date" class="form-control" value="<?= $assignment['assignment_end_date'] ? date('Y-m-d', strtotime($assignment['assignment_end_date'])) : '' ?>">
                            </div>
                        </div>
                        <div class="mt-3">
                            <button type="submit" class="btn btn-primary me-2">Update</button>
                            <a href="index.php?section=assignments" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>

        <?php else: ?>

            <div class="card">
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-striped table-hover mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th>ID</th>
                                    <th>Agent</th>
                                    <th>Barangay</th>
                                    <th>Shift</th>
                                    <th>Status</th>
                                    <th>Assignment Date</th>
                                    <th>Assignment End Date</th>
                                    <th class="text-center">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach (($assignments ?? []) as $as): ?>
                                    <tr>
                                        <td><?= htmlspecialchars($as['assignment_id']) ?></td>
                                        <td><?= htmlspecialchars($as['agent_first_name'] . ' ' . $as['agent_last_name']) ?></td>
                                        <td><?= htmlspecialchars($as['baranggay_name']) ?></td>
                                        <td><?= htmlspecialchars($as['shift_name']) ?></td>
                                        <td>
                                            <span class="badge bg-<?= $as['assignment_status'] === 'active' ? 'primary' : 'success' ?>">
                                                <?= htmlspecialchars($as['assignment_status']) ?>
                                            </span>
                                        </td>
                                        <td><?= htmlspecialchars($as['assignment_date']) ?></td>
                                        <td>
                                            <?php if ($as['assignment_end_date']): ?>
                                                <?= htmlspecialchars($as['assignment_end_date']) ?>
                                            <?php else: ?>
                                                <span class="text-muted">Not ended</span>
                                            <?php endif; ?>
                                        </td>
                                        
                                        <td class="text-center">
                                            <a href="index.php?section=assignments&action=update&id=<?= $as['assignment_id'] ?>" class="btn btn-sm btn-outline-primary me-1">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <?php if ($as['assignment_status'] === 'active'): ?>
                                                <a href="index.php?section=assignments&action=done&id=<?= $as['assignment_id'] ?>" class="btn btn-sm btn-outline-success" onclick="return confirm('Mark as done?');">
                                                    <i class="bi bi-check-lg"></i>
                                                </a>
                                            <?php endif; ?>
                                        </td>
                                    </tr>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                    <?php if (empty($assignments ?? [])): ?>
                        <div class="text-center py-4 text-muted">No assignments found.</div>
                    <?php endif; ?>
                </div>
            </div>

        <?php endif; ?>

    <?php endif; ?>

    <script>
        var assignForm = document.getElementById('assignForm');
        if (assignForm) assignForm.addEventListener('submit', function (e) {
            var select = document.querySelector('select[name="agent_id"]');
            var option = select.options[select.selectedIndex];
            if (option && option.dataset.status !== 'available') {
                e.preventDefault();
                alert('This agent is still on mission and cannot be assigned again.');
            }
        });
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</div>
</body>
</html>