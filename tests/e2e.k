import std;
import config_kcl from "..";

fn main() {
    var c = config_kcl::Config { .. };
    var e = config_kcl::Error { .. };
    assert(config_kcl::count(c) == 0 && !config_kcl::has(c, "box.x"));
    assert(config_kcl::get_or(c, "box.x", "0") == "0" && config_kcl::get_i64(c, "box.x", -1) == -1);

    assert(config_kcl::parse_kcl(c, "", 0, e) && config_kcl::parse_kcl(c, "box {\nx=42\n}\n", 1, e));
    let j = config_kcl::find_key(c, "box.x");
    assert(j >= 0 && c.items[j].value[..] == "42");
    assert(config_kcl::has(c, "box.x") && config_kcl::get(c, "box.x") == "42");
    assert(config_kcl::get_or(c, "box.x", "0") == "42" && config_kcl::get_i64(c, "box.x", 0) == 42);
    assert(config_kcl::count(c) == 1);

    assert(config_kcl::parse_kcl(c, "a=\"old\"", 2, e));
    assert(!config_kcl::parse_kcl(c, "a=1\na=2", 3, e) && e.line == 2 && e.key[..] == "a");
    assert(c.items[1].value[..] == "old" && config_kcl::parse_kcl(c, "a='new'", 3, e));
    assert(c.items[1].layer == 3 && c.items[1].value[..] == "new");
    assert(config_kcl::count(c) == 2);

    config_kcl::reset(c);
    assert(config_kcl::count(c) == 0 && !config_kcl::has(c, "a"));
    print("E2E OK");
}
