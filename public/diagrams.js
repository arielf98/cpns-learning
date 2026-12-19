export const needsDiagram = topic => /\bfigural\b|\bpenalaran\s+matriks\b/i.test(topic);
export const isDiagramPath = path => typeof path === 'string' && /^\/figural\/[a-z0-9-]{1,80}\.png$/.test(path);
