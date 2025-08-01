const { buildModule } = require("@nomicfoundation/hardhat-ignition/modules");

module.exports = buildModule("PrizeClaimModule", (m) => {
  const pointSystemAddress = m.getParameter(
    "pointSystemAddress",
    "0x4542954fF1E6D306895904e10cE2B54159d2260e"
  );
  const PrizeClaim = m.contract("PrizeClaim", [pointSystemAddress]);

  return { PrizeClaim };
});
