shader_type canvas_item;

// Ranges from 0 to 1 over the course of the transition.
uniform float progress : hint_range(0, 1);

// Size of each diamond, in pixels.
uniform float diamondPixelSize = 10.0;

// Set to true to reverse the transition direction.
uniform bool reverse = false;

void fragment() {
	float xFraction = fract(FRAGCOORD.x / diamondPixelSize);
	float yFraction = fract(FRAGCOORD.y / diamondPixelSize);
	float xDistance = abs(xFraction - 0.5);
	float yDistance = abs(yFraction - 0.5);
	float pattern = xDistance + yDistance + UV.x + UV.y;

	float effectiveProgress = reverse ? (1.0 - progress) : progress;

	if (reverse) {
		if (pattern < effectiveProgress * 4.0) {
			discard;
		}
	} else {
		if (pattern > effectiveProgress * 4.0) {
			discard;
		}
	}
}
