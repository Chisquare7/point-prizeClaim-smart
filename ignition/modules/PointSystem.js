const { buildModule } = require("@nomicfoundation/hardhat-ignition/modules");

module.exports = buildModule("PointSystemModule", (m) => {
  const pointSystem = m.contract("PointSystem", []);

  return { pointSystem };
});
