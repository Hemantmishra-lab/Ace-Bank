<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard | AceBank Lite</title>

    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">

    <style>
        :root {
            --primary: #1e3a8a;
            --secondary: #fbbf24;
            --success: #10b981;
            --danger: #ef4444;
            --bg: #f8fafc;
            --card: #ffffff;
            --text-main: #0f172a;
            --text-muted: #64748b;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Plus Jakarta Sans', sans-serif; }

        body { background: var(--bg); color: var(--text-main); min-height: 100vh; padding-bottom: 50px; }

        /* --- Header --- */
        header {
            background: var(--primary);
            color: white;
            padding: 1rem 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        header h1 { font-size: 1.5rem; font-weight: 800; }
        header h1 span { color: var(--secondary); }

        nav ul { display: flex; list-style: none; gap: 20px; align-items: center; }
        nav a { color: white; text-decoration: none; font-size: 0.9rem; font-weight: 500; transition: 0.3s; }
        nav a:hover { color: var(--secondary); }

        .logout-btn { background: rgba(255,255,255,0.1); padding: 8px 16px; border-radius: 8px; border: 1px solid rgba(255,255,255,0.2); }
        .logout-btn:hover { background: var(--danger); border-color: var(--danger); color: white; }

        /* --- Welcome Section --- */
        .container { max-width: 1200px; margin: 30px auto; padding: 0 20px; }

        .welcome-header { margin-bottom: 30px; animation: fadeIn 0.8s ease; }
        .welcome-header h1 { font-size: 2rem; color: var(--text-main); }
        .acc-badge { background: #e2e8f0; padding: 4px 12px; border-radius: 50px; font-size: 0.9rem; color: var(--primary); font-weight: 700; }

        /* --- Grid Layout --- */
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 24px;
            margin-bottom: 40px;
        }

        .card {
            background: var(--card);
            padding: 24px;
            border-radius: 20px;
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05);
            border: 1px solid #f1f5f9;
            transition: transform 0.3s;
        }
        .card:hover { transform: translateY(-5px); }

        .card-title { font-size: 0.85rem; color: var(--text-muted); font-weight: 600; text-transform: uppercase; margin-bottom: 15px; display: flex; align-items: center; gap: 8px; }
        .card-title i { font-size: 1.2rem; color: var(--primary); }

        /* Balance Card Special */
        .balance-card { background: linear-gradient(135deg, var(--primary) 0%, #1e40af 100%); color: white; }
        .balance-card .card-title, .balance-card .card-title i { color: rgba(255,255,255,0.7); }
        .balance-amount { font-size: 2.5rem; font-weight: 800; margin: 10px 0; }

        /* Forms in Cards */
        input {
            width: 100%;
            padding: 12px;
            margin-bottom: 12px;
            border: 1.5px solid #e2e8f0;
            border-radius: 10px;
            outline: none;
            font-size: 0.95rem;
        }
        input:focus { border-color: var(--primary); }

        button {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 10px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
        }
        .btn-action { background: var(--primary); color: white; }
        .btn-action:hover { background: #172554; }

        /* --- Table Section --- */
        .transactions-section { background: var(--card); border-radius: 20px; padding: 24px; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05); }
        .table-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }

        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; padding: 12px; color: var(--text-muted); font-size: 0.85rem; border-bottom: 1px solid #f1f5f9; }
        td { padding: 16px 12px; border-bottom: 1px solid #f1f5f9; font-size: 0.95rem; }

        .badge { padding: 4px 10px; border-radius: 6px; font-size: 0.75rem; font-weight: 700; text-transform: uppercase; }
        .badge-deposit { background: #d1fae5; color: var(--success); }
        .badge-withdraw { background: #fee2e2; color: var(--danger); }
        .badge-transfer { background: #e0e7ff; color: var(--primary); }

        .amount-text { font-weight: 700; }
        .amt-plus { color: var(--success); }
        .amt-minus { color: var(--danger); }

        @keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }

        @media (max-width: 768px) {
            header { flex-direction: column; gap: 15px; text-align: center; }
            .dashboard-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<header>
    <h1>Ace<span>Bank</span></h1>
    <nav>
        <ul>
            <li><a href="ChangePassword.jsp"><i class="ri-settings-4-line"></i> Change Password</a></li>
            <li><a href="Logout" class="logout-btn"><i class="ri-logout-box-r-line"></i> Logout</a></li>
        </ul>
    </nav>
</header>

<main class="container">
    <div class="welcome-header">
        <h1>Hello, ${sessionScope.firstName} 👋</h1>
        <p>A/C Number: <span class="acc-badge">${sessionScope.accountNumber}</span></p>
    </div>

    <div class="dashboard-grid">
        <div class="card balance-card">
            <div class="card-title"><i class="ri-wallet-3-line"></i> Total Balance</div>
            <div class="balance-amount">₹ ${sessionScope.balance}</div>
            <p style="opacity: 0.8; font-size: 0.8rem;">Available for instant withdrawal</p>
        </div>

        <div class="card">
            <div class="card-title"><i class="ri-hand-coin-line"></i> Request Loan</div>
            <form action="LoanRequest" method="post">
                <select name="loanType" style="width: 100%; padding: 12px; margin-bottom: 12px; border: 1.5px solid #e2e8f0; border-radius: 10px;">
                    <option value="Personal">Personal Loan</option>
                    <option value="Home">Home Loan</option>
                    <option value="Car">Car Loan</option>
                    <option value="Education">Education Loan</option>
                </select>
                <input type="number" name="loanAmount" placeholder="Amount (₹)" required min="10000">
                <button type="submit" class="btn-action" style="background: #059669;">Apply for Loan</button>
            </form>
        </div>

        <div class="card">
            <div class="card-title"><i class="ri-add-circle-line"></i> Quick Deposit</div>
            <form action="home" method="post">
                <input type="number" name="deposit" placeholder="Amount (₹)" required min="1">
                <button type="submit" class="btn-action">Add Funds</button>
            </form>
        </div>

        <div class="card">
            <div class="card-title"><i class="ri-send-plane-fill"></i> Send Money</div>
            <form action="home" method="post">
                <input type="text" name="toAccount" placeholder="Recipient A/C No" required>
                <input type="number" name="toAmount" placeholder="Amount (₹)" required min="1">
                <button type="submit" class="btn-action">Transfer Now</button>
            </form>
        </div>

        <div class="card">
            <div class="card-title"><i class="ri-bank-card-line"></i> Withdraw</div>
            <form action="home" method="post">
                <input type="number" name="withdraw" placeholder="Amount (₹ )" required min="1">
                <button type="submit" class="btn-action" style="background: #334155;">Withdraw Money</button>
            </form>
        </div>
    </div>

    <section class="transactions-section">
        <div class="table-header">
            <h3>Recent Transactions</h3>
            <button style="width: auto; padding: 8px 16px; background: #f1f5f9; color: var(--text-main); font-size: 0.8rem;">
                <i class="ri-download-2-line"></i> Statement
            </button>
        </div>

        <div style="overflow-x: auto;">
            <table>
                <thead>
                    <tr>
                        <th>Date & Time</th>
                        <th>Type</th>
                        <th>Details</th>
                        <th>Amount</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="tx" items="${sessionScope.transactionDetailsList}">
                        <tr>
                            <td style="color: var(--text-muted); font-size: 0.85rem;">${tx.createdAt()}</td>
                            <td>
                                <span class="badge badge-${tx.txType().toLowerCase()}">${tx.txType()}</span>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${tx.txType() == 'TRANSFER'}">
                                        <span style="font-weight: 600;">
                                            ${tx.senderAccount() == sessionScope.accountNumber ? 'To: ' : 'From: '}
                                            ${tx.senderAccount() == sessionScope.accountNumber ? tx.receiverAccount() : tx.senderAccount()}
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color: var(--text-muted);">${tx.remark()}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="amount-text ${tx.txType() == 'DEPOSIT' || (tx.txType() == 'TRANSFER' && tx.receiverAccount() == sessionScope.accountNumber) ? 'amt-plus' : 'amt-minus'}">
                                ${tx.txType() == 'DEPOSIT' || (tx.txType() == 'TRANSFER' && tx.receiverAccount() == sessionScope.accountNumber) ? '+' : '-'} ₹${tx.amount()}
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty sessionScope.transactionDetailsList}">
                        <tr>
                            <td colspan="4" style="text-align: center; padding: 40px; color: var(--text-muted);">No transactions yet.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </section>
</main>

</body>
</html>