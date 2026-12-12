import std;
import config_kcl from "..";

fn main() {
    var c = config_kcl::Config { .. }; var e = config_kcl::Error { .. };
    assert(config_kcl::parse_kcl(c, "", 0, e) && config_kcl::parse_kcl(c, "box {\nx=42\n}\n", 1, e));
    let j = config_kcl::find_key(c, "box.x"); assert(j >= 0 && c.items[j].value[..] == "42");
    assert(config_kcl::parse_kcl(c, "a=\"old\"", 2, e));
    assert(!config_kcl::parse_kcl(c, "a=1\na=2", 3, e) && e.line == 2 && e.key[..] == "a");
    assert(c.items[1].value[..] == "old" && config_kcl::parse_kcl(c, "a='new'", 3, e));
    assert(c.items[1].layer == 3 && c.items[1].value[..] == "new");
    print("E2E OK");
}
