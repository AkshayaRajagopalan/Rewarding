import React, { useEffect, useState } from "react";
import "../index.css";
import { Reward, User } from "./types";
import { toast } from "react-toastify";

interface Props {
  reward: Reward;
  user: User;
  readOnly?: boolean;
  refetch?: () => void;
}

export default function RewardCard(props: Props) {
  const { reward, user, readOnly, refetch } = props;

  const hasSufficientPoints = reward.points_required <= user.points_balance;

  function redeemReward() {
    if (!hasSufficientPoints) {
      toast.error(
        `Need ${reward.points_required - user.points_balance} more points to redeem`,
      );
      return;
    }
    fetch("/redeem", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        reward_id: reward.id,
        user_id: user.id,
      }),
    }).then((r) => {
      if (r.ok) {
        refetch && refetch();
        r.json().then(() =>
          toast.success(`${reward.name} successfully redeemed`),
        );
      } else {
        r.json().then((err) => toast.error(err.errors.join(", ")));
      }
    });
  }

  return (
    <div style={{ padding: 3 }}>
      <div className="container" style={{ width: "30vw", height: "280px" }}>
        <img
          src={reward.image_url as string}
          style={{ height: "280px", borderRadius: 20 }}
        />
        {!readOnly && (
          <button onClick={redeemReward} className="btn">
            Click to Redeem
          </button>
        )}
      </div>

      <p style={{ marginBottom: 0 }}>{reward.name}</p>
      <p style={{ color: !!hasSufficientPoints || readOnly ? "black" : "red" }}>
        {reward.points_required} Points
      </p>
    </div>
  );
}
