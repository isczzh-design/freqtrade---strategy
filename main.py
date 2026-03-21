import json
from pathlib import Path

TODO_FILE = Path("todos.json")


def load_todos() -> list[dict[str, bool | str]]:
    if not TODO_FILE.exists():
        return []

    with TODO_FILE.open("r", encoding="utf-8") as file:
        return json.load(file)



def save_todos(todos: list[dict[str, bool | str]]) -> None:
    with TODO_FILE.open("w", encoding="utf-8") as file:
        json.dump(todos, file, ensure_ascii=False, indent=2)



def show_menu() -> None:
    print("\n=== 待办事项 CLI ===")
    print("1. 查看待办事项")
    print("2. 添加待办事项")
    print("3. 标记完成")
    print("4. 删除待办事项")
    print("5. 退出")



def list_todos(todos: list[dict[str, bool | str]]) -> None:
    if not todos:
        print("\n当前没有待办事项。")
        return

    print("\n待办事项列表：")
    for index, todo in enumerate(todos, start=1):
        status = "✅" if todo["done"] else "⬜"
        print(f"{index}. {status} {todo['title']}")



def add_todo(todos: list[dict[str, bool | str]]) -> None:
    title = input("请输入待办事项内容：").strip()
    if not title:
        print("待办事项内容不能为空。")
        return

    todos.append({"title": title, "done": False})
    save_todos(todos)
    print("添加成功。")



def complete_todo(todos: list[dict[str, bool | str]]) -> None:
    if not todos:
        print("没有可完成的待办事项。")
        return

    list_todos(todos)
    choice = input("请输入要标记完成的序号：").strip()
    if not choice.isdigit():
        print("请输入有效的数字序号。")
        return

    index = int(choice) - 1
    if index < 0 or index >= len(todos):
        print("序号超出范围。")
        return

    todos[index]["done"] = True
    save_todos(todos)
    print("已标记为完成。")



def delete_todo(todos: list[dict[str, bool | str]]) -> None:
    if not todos:
        print("没有可删除的待办事项。")
        return

    list_todos(todos)
    choice = input("请输入要删除的序号：").strip()
    if not choice.isdigit():
        print("请输入有效的数字序号。")
        return

    index = int(choice) - 1
    if index < 0 or index >= len(todos):
        print("序号超出范围。")
        return

    removed = todos.pop(index)
    save_todos(todos)
    print(f"已删除：{removed['title']}")



def main() -> None:
    todos = load_todos()

    while True:
        show_menu()
        choice = input("请选择操作（1-5）：").strip()

        if choice == "1":
            list_todos(todos)
        elif choice == "2":
            add_todo(todos)
        elif choice == "3":
            complete_todo(todos)
        elif choice == "4":
            delete_todo(todos)
        elif choice == "5":
            print("再见！")
            break
        else:
            print("无效选择，请输入 1 到 5。")


if __name__ == "__main__":
    main()
