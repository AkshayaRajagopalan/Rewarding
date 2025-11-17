import React, { useEffect, useState } from "react";
import "../index.css";
import RewardCard from "./RewardCard";
import { Reward, User } from "./types";

interface Props {
  user: User | null;
}

export default function PastRewardsPage(props: Props) {
  const { user } = props;
  const [rewards, setRewards] = useState<Reward[]>();

  useEffect(() => {
    fetch("/redemptions")
      .then((response) => {
        if (response.ok) {
          return response.json();
        }
      })
      .then(setRewards);
  }, []);
  return (
    <div>
      <div
        style={{
          display: "flex",
          paddingLeft: "5vw",
          paddingRight: "5vw",
          flexWrap: "wrap",
          textAlign: "center",
        }}
      >
        {rewards ? (
          rewards.map((reward) => (
            <div
              key={reward.id.toString()}
              style={{ minWidth: "30vw", maxWidth: "30vw" }}
            >
              <RewardCard reward={reward} user={user!} readOnly />
            </div>
          ))
        ) : (
          <div>No rewards redeemed yet.</div>
        )}
      </div>
    </div>
  );
}
