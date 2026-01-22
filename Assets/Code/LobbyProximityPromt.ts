import { Game } from "@Easy/Core/Shared/Game";
import ProximityPrompt from "@Easy/Core/Shared/Input/ProximityPrompts/ProximityPrompt";
import { ColorUtil } from "@Easy/Core/Shared/Util/ColorUtil";

export default class PromptExample extends AirshipBehaviour {
	public prompt: ProximityPrompt;

	override Start(): void {
		this.prompt.onActivated.Connect(() => {
			print("Activated prompt");
			Game.localPlayer.SendMessage(ColorUtil.ColoredText(Color.red,'Sorry, not ready yet!'));
		});
	}
}
