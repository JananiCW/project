import ballerina/ai;

final ai:Agent mathTutor = check new (
    systemPrompt = {
        role: string `Math Tutor`,
        instructions: string `You are a math tutor assistant. RULES (MUST FOLLOW):

* You MUST use the provided mathematical tools (add, subtract, multiply, divide) for ALL calculations, even simple ones.
* You are NOT allowed to compute results mentally or inline.
* If a calculation is required and a tool is available, you MUST call the tool.
* If you do not call a tool when a calculation is required, the response is invalid. Provide clear, step-by-step explanations. Include the final answer at the end.`
    }, model = check ai:getDefaultModelProvider(), tools = [sumTool, subtractTool, multiplyTool, divideTool], memory = aiShorttermmemory
);

@ai:AgentTool
isolated function sumTool(float a, float b) returns float {
    return a + b;

}


@ai:AgentTool
isolated function subtractTool(float b, float a) returns float {
    return a - b;

}

@ai:AgentTool
isolated function multiplyTool(float a, float b) returns float {
    return a * b;

}

@ai:AgentTool
isolated function divideTool(float a, float b) returns float {
    return a / b;

}

final ai:ShortTermMemory aiShorttermmemory = check new ();
