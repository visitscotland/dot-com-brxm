import strRepeat from "../../assets/src/scripts/global/helpers/helpers";

// Test all helpers functions
describe("Helpers", () => {
    test("strRepeat: Repeats a string n times", () => {
        const repeatedString = strRepeat("hello", 3);

        expect(repeatedString).toBe("hellohellohello");
    });
});
