import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  // Emit a self-contained server in .next/standalone (see scripts/package-deploy.sh)
  output: "standalone",
  outputFileTracingRoot: __dirname,
};

export default nextConfig;
