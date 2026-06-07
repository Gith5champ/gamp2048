import { useEffect, useState } from "react";
import { ethers } from "ethers";

import {
  createEmptyBoard,
  addRandomTile,
  moveLeft,
  moveRight,
  moveUp,
  moveDown,
} from "./game";

import { CONTRACTS, TRACKER_ABI } from "./contracts";

function App() {
  const [account, setAccount] = useState("");
  const [board, setBoard] = useState(createEmptyBoard());
  const [score, setScore] = useState(0);
  const [moves, setMoves] = useState(0);
  const [highestTile, setHighestTile] = useState(2);

  // =========================
  // WALLET CONNECTION
  // =========================
  async function connectWallet() {
    if (!window.ethereum) {
      alert("Please install MetaMask");
      return;
    }

    const accounts = await window.ethereum.request({
      method: "eth_requestAccounts",
    });

    setAccount(accounts[0]);
  }

  // =========================
  // SUBMIT SCORE ON-CHAIN
  // =========================
  async function submitScore(finalScore) {
  try {
    if (!window.ethereum) {
      alert("MetaMask not found");
      return;
    }

    const provider = new ethers.BrowserProvider(window.ethereum);
    const signer = await provider.getSigner();

    const tracker = new ethers.Contract(
      CONTRACTS.tracker,
      TRACKER_ABI,
      signer
    );

    console.log("Submitting:", {
      moves,
      score: finalScore,
      highestTile,
    });

    const tx = await tracker.submitGame(
      moves,
      finalScore,
      highestTile
    );

    await tx.wait();

    alert("Score submitted successfully!");
  } catch (err) {
    console.error(err);
    alert(err?.reason || err?.message || "Failed to submit score");
  }
}


  // =========================
  // INIT GAME BOARD
  // =========================
  useEffect(() => {
    let b = createEmptyBoard();
    b = addRandomTile(b);
    b = addRandomTile(b);
    setBoard([...b]);
  }, []);

  // =========================
  // UPDATE BOARD AFTER MOVE
  // =========================
  function updateBoard(result) {
    setMoves((prev) => prev + 1);

    let newBoard = addRandomTile(result.board);
    setBoard([...newBoard]);
    setScore((prev) => prev + result.score);

    setHighestTile((prev) => Math.max(prev, ...result.board.flat().filter(Boolean)));
  }

  // =========================
  // KEY CONTROLS
  // =========================
  function handleKey(e) {
    let result;

    switch (e.key) {
      case "ArrowLeft":
        result = moveLeft(board);
        break;
      case "ArrowRight":
        result = moveRight(board);
        break;
      case "ArrowUp":
        result = moveUp(board);
        break;
      case "ArrowDown":
        result = moveDown(board);
        break;
      default:
        return;
    }

    updateBoard(result);
  }

  useEffect(() => {
    window.addEventListener("keydown", handleKey);
    return () => window.removeEventListener("keydown", handleKey);
  });

  // =========================
  // UI
  // =========================
  return (
    <div style={{ textAlign: "center", marginTop: "40px" }}>
      <h1>🎮 GAMP 2048</h1>

      {/* Wallet */}
      <button onClick={connectWallet}>
        {account
          ? `${account.slice(0, 6)}...${account.slice(-4)}`
          : "Connect Wallet"}
      </button>

      {/* Score */}
      <h2>Score: {score}</h2>

      {/* Submit to blockchain */}
      <button
        onClick={() => submitScore(score)}
        style={{ marginBottom: "20px" }}
      >
        Submit Score On-Chain
      </button>

      {/* Game Board */}
      <div
        style={{
          width: "400px",
          height: "400px",
          margin: "20px auto",
          display: "grid",
          gridTemplateColumns: "repeat(4, 1fr)",
          gap: "10px",
        }}
      >
        {board.flat().map((value, i) => (
          <div
            key={i}
            style={{
              background: value === 0 ? "#cdc1b4" : "#eee4da",
              borderRadius: "5px",
              display: "flex",
              alignItems: "center",
              justifyContent: "center",
              fontSize: "24px",
              fontWeight: "bold",
              minHeight: "90px",
            }}
          >
            {value !== 0 ? value : ""}
          </div>
        ))}
      </div>
    </div>
  );
}

export default App;
