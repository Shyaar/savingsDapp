import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("SavingsDappModule", (m) => {

  const tokenAddress = "0x779D3D16b40C1b1C60c14Cac1654022edD51465e";
  const savings = m.contract("SavingsDapp", [tokenAddress]);

  return { savings };
});
