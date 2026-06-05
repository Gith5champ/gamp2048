export function createEmptyBoard() {
  return Array(4)
    .fill(null)
    .map(() => Array(4).fill(0));
}

export function addRandomTile(board) {
  const empty = [];

  for (let r = 0; r < 4; r++) {
    for (let c = 0; c < 4; c++) {
      if (board[r][c] === 0) empty.push([r, c]);
    }
  }

  if (empty.length === 0) return board;

  const [r, c] = empty[Math.floor(Math.random() * empty.length)];
  board[r][c] = Math.random() < 0.9 ? 2 : 4;

  return board;
}

// compress + merge a row
function slide(row) {
  let arr = row.filter((v) => v !== 0);

  let score = 0;

  for (let i = 0; i < arr.length - 1; i++) {
    if (arr[i] === arr[i + 1]) {
      arr[i] *= 2;
      score += arr[i];
      arr[i + 1] = 0;
    }
  }

  arr = arr.filter((v) => v !== 0);

  while (arr.length < 4) arr.push(0);

  return { row: arr, score };
}

// move left
export function moveLeft(board) {
  let newBoard = [];
  let totalScore = 0;

  for (let r = 0; r < 4; r++) {
    let result = slide(board[r]);
    newBoard.push(result.row);
    totalScore += result.score;
  }

  return { board: newBoard, score: totalScore };
}

// rotate helpers
function rotateRight(board) {
  let newBoard = createEmptyBoard();

  for (let r = 0; r < 4; r++) {
    for (let c = 0; c < 4; c++) {
      newBoard[c][3 - r] = board[r][c];
    }
  }

  return newBoard;
}

function rotateLeft(board) {
  let newBoard = createEmptyBoard();

  for (let r = 0; r < 4; r++) {
    for (let c = 0; c < 4; c++) {
      newBoard[3 - c][r] = board[r][c];
    }
  }

  return newBoard;
}

// move functions
export function moveRight(board) {
  let reversed = board.map((row) => row.reverse());
  let result = moveLeft(reversed);

  return {
    board: result.board.map((row) => row.reverse()),
    score: result.score,
  };
}

export function moveUp(board) {
  let rotated = rotateLeft(board);
  let result = moveLeft(rotated);

  return {
    board: rotateRight(result.board),
    score: result.score,
  };
}

export function moveDown(board) {
  let rotated = rotateRight(board);
  let result = moveLeft(rotated);

  return {
    board: rotateLeft(result.board),
    score: result.score,
  };
}