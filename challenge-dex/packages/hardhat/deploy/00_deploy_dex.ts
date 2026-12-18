import { parseEther } from "viem";
import { artifacts, deployScript } from "../rocketh/deploy.js";

/**
 * Deploys "Balloons" and "DEX", then seeds the DEX with initial liquidity.
 *
 * On the local Hardhat chain the pool starts with 5 ETH + 5 BAL (as in the challenge).
 * On a live testnet (e.g. Sepolia) it starts with 0.01 ETH + 0.01 BAL to save testnet ETH;
 * the 1:1 price ratio is the same.
 */
export default deployScript(
  async env => {
    const { deploy, execute, namedAccounts } = env;
    const { deployer } = namedAccounts;

    const isLocal = env.network.chain.id === 31337;
    const initialEth = isLocal ? parseEther("5") : parseEther("0.01");
    const initialTokens = isLocal ? parseEther("5") : parseEther("0.01");

    const balloons = await deploy("Balloons", {
      account: deployer,
      artifact: artifacts.Balloons,
      args: [],
    });

    const dex = await deploy("DEX", {
      account: deployer,
      artifact: artifacts.DEX,
      args: [balloons.address],
    });

    // CHECKPOINT 3: approve the DEX to take Balloons from the deployer, then init the pool.
    console.log("Approving DEX (" + dex.address + ") to take Balloons from main account...");
    await execute(balloons, { functionName: "approve", args: [dex.address, parseEther("100")], account: deployer });
    console.log("INIT exchange...");
    await execute(dex, { functionName: "init", args: [initialTokens], value: initialEth, account: deployer });
  },
  // Tags are useful if you have multiple deploy files and only want to run one of them.
  // e.g. yarn deploy --tags DEX
  { tags: ["Balloons", "DEX"] },
);
