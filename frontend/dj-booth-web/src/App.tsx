import { useEffect, useState } from "react";

function App() {
  const [status, setStatus] = useState<string | null>(null);
  const [time, setTime] = useState<string | null>(null);

  useEffect(() => {
    // Call your backend API
    fetch("http://localhost:5287/api/health/ping")
      .then((res) => res.json())
      .then((data) => {
        setStatus(data.status);
        setTime(data.time);
      })
      .catch((err) => {
        console.error("Error fetching backend:", err);
      });
  }, []);

  return (
    <div style={{ padding: "2rem", fontFamily: "sans-serif" }}>
      <h1>Backend Health Check</h1>
      {status ? (
        <div>
          <p>Status: {status}</p>
          <p>Time: {time}</p>
        </div>
      ) : (
        <p>Loading...</p>
      )}
    </div>
  );
}

export default App;
