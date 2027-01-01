export type RefItem = {
    id?: string;
    ref: string;
    displayRef?: string;
    text: string;
    title?: string;
};

export type ShlokBlock = {
    shlokNumber: number;
    shlokCount: number; // Verses covered: 1, or more for ranges like "8-9"
    shlokSanskrit: string | null;
    shlokTransliteration: string | null;

    // placeholders
    shlokAudioUrl: string | null;
    shlokExplanation: string;

    references: Record<string, RefItem[]>;

    // key = source + ":" + ref
    referenceAudioUrlByKey: Record<string, string | null>;
};
