import React, { useEffect, useState } from "react";
import "../index.css";
import RewardCard from "./RewardCard";
import { Reward, User } from "./types";

interface Props {
  user: User | null;
  refetch: () => void;
}

export default function HomePage(props: Props) {
  const { user, refetch } = props;
  const [rewards, setRewards] = useState<Reward[]>();

  function fetchAndSetRewards() {
    fetch("/rewards")
      .then((response) => {
        return response.json();
      })
      .then(setRewards);
  }

  function refetchData() {
    fetchAndSetRewards();
    refetch();
  }

  useEffect(() => {
    fetchAndSetRewards();
  }, []);
  return (
    <div className="Home">
      <div className="lander">
        <h1>Rewarding</h1>
        <p className="text-muted">Reward yourself. You deserve it!</p>
        <br />
        {user && (
          <div>
            <div>Available Rewards</div>
            <br />
            <p>Points remaining: {user.points_balance}</p>
            <div
              style={{
                display: "flex",
                paddingLeft: "5vw",
                paddingRight: "5vw",
                flexWrap: "wrap",
              }}
            >
              {rewards ? (
                rewards.map((reward) => (
                  <div
                    key={reward.id.toString()}
                    style={{ minWidth: "30vw", maxWidth: "30vw" }}
                  >
                    <RewardCard
                      reward={reward}
                      user={user!}
                      refetch={refetchData}
                    />
                  </div>
                ))
              ) : (
                <div>No rewards available.</div>
              )}
            </div>
          </div>
        )}
      </div>
    </div>
  );
}
