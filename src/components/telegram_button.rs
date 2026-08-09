use yew::prelude::*;

#[derive(PartialEq, Properties, Clone)]
pub struct TelegramButtonProps {
    pub onauth: String,
    #[prop_or_default]
    pub active: bool,
}

#[function_component(TelegramButton)]
pub fn telegram_button(props: &TelegramButtonProps) -> Html {
    let TelegramButtonProps { onauth, active } = props.clone();

    html! {
        <div style="height: 40px;">
            if active {
                <script
                    async=true
                    src="https://telegram.org/js/telegram-widget.js?22"
                    data-telegram-login={ crate::TELEGRAM_BOT_LOGIN }
                    data-size="large"
                    data-radius="5"
                    data-onauth={ onauth }
                    data-request-access="write"
                ></script>
            }
        </div>
    }
}
