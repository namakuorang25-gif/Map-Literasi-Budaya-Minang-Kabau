export function getRegionIdFromTarget(target) {
	const path = target?.closest?.('[data-region], path[id]');
	return path?.dataset?.region ?? path?.id ?? null;
}
