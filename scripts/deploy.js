const { ethers } = require("hardhat");

async function main(){

  const Registration = await ethers.getContractFactory("Registration");
  const registry = await Registration.deploy();
  await registry.waitForDeployment();

  const Voting = await ethers.getContractFactory("Voting");
  const voting = await Voting.deploy(
      await registry.getAddress()
  );
  await voting.waitForDeployment();

  console.log("✅ Registry deployed to:", await registry.getAddress());
  console.log("✅ Voting deployed to:", await voting.getAddress());

}

main().catch(console.error);
