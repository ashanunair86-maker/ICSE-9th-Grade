"use client";
import { useParams } from "next/navigation";
import InteractiveModules, { MATHS_MODULES } from "@/components/InteractiveModules";

export default function ModulePage() {
  const params   = useParams();
  const chapterId = params?.chapterId as string;
  const data      = MATHS_MODULES[chapterId];

  if (!data) {
    return (
      <div style={{ padding: 40, textAlign: "center", fontFamily: "Nunito, sans-serif" }}>
        <div style={{ fontSize: 48 }}>🔍</div>
        <div style={{ fontSize: 18, fontWeight: 700, marginTop: 12 }}>Module not found for {chapterId}</div>
      </div>
    );
  }

  return (
    <InteractiveModules
      moduleData={{ chapterId, ...data }}
      onComplete={() => {}}   // no quiz redirect in standalone mode
      standalone={true}
    />
  );
}
