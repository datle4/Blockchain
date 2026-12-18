import { artifacts, deployScript } from "../rocketh/deploy.js";

export default deployScript(
  async env => {
    const diceGame = env.get("DiceGame");
    const diceGameAddress = diceGame.address;

    // Deploy RiggedRoll pointing at the deployed DiceGame.
    // The deployer stays the owner (it is the account that can call withdraw()).
    await env.deploy("RiggedRoll", {
      account: env.namedAccounts.deployer,
      artifact: artifacts.RiggedRoll,
      args: [diceGameAddress],
    });
  },
  { tags: ["RiggedRoll"] },
);
