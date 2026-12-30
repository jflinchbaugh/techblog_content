div(class: 'navbar navbar-default navbar-fixed-top', role: 'navigation') {
    div(class: 'container') {
        div(class: 'navbar-header') {
            button(
                type: 'button',
                class: 'navbar-toggle',
                'data-toggle': 'collapse',
                'data-target': '.navbar-collapse'
            ) {
               span(class: 'sr-only', 'Toggle navigation')
               span(class: 'icon-bar', '')
               span(class: 'icon-bar', '')
               span(class: 'icon-bar', '')
            }
            a(
                class: 'navbar-brand',
                href: "${content.rootpath}index.html",
                config.blog_title
            )
        }
        div(class: 'navbar-collapse collapse') {
            ul(class: 'nav navbar-nav') {
                li {
                    a(href: "${content.rootpath}archive.html", 'Archive')
                }
                li(class: 'dropdown') {
                    a(
                        href: '#',
                        class: 'dropdown-toggle',
                        'data-toggle': 'dropdown'
                    ) {
                        yieldUnescaped 'Tags '
                        b(class: 'caret', '')
                    }
                    ul(class: 'dropdown-menu') {
                        li {
                            div(class: 'row', style: 'width: 20em') {
                                def tags = alltags.collect().toSorted().findAll()
                                def half = (tags.size() / 2 + 1) as Integer
                                div(class: 'col-xs-6') {
                                    ul(class: 'list-unstyled') {
                                        tags.take(half).each { t ->
                                            li {
                                                a(
                                                    href: "${content.rootpath}tags/${t.replace(' ', '-')}.html",
                                                    t
                                                )
                                            }
                                        }
                                    }
                                }
                                div(class: 'col-xs-6') {
                                    ul(class: 'list-unstyled') {
                                        tags.drop(half).each { t ->
                                            li {
                                                a(
                                                    href: "${content.rootpath}tags/${t.replace(' ', '-')}.html",
                                                    t
                                                )
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                li(class: 'dropdown') {
                    a(
                        href: '#',
                        class: 'dropdown-toggle',
                        'data-toggle': 'dropdown'
                    ) {
                        yieldUnescaped 'Resume '
                        b(class: 'caret', '')
                    }
                    ul(class: 'dropdown-menu') {
                        li {
                            a(
                                href: "${content.rootpath}resume.txt",
                                target: '_blank',
                                'TXT'
                            )
                        }
                        li {
                            a(
                                href: "${content.rootpath}resume.pdf",
                                target: '_blank',
                                'PDF'
                            )
                        }
                    }
                }
            }
            ul(class: 'nav navbar-nav navbar-right') {
                li(class: 'dropdown') {
                    a(
                        href: '#',
                        class: 'dropdown-toggle',
                        'data-toggle': 'dropdown'
                    ) {
                        yieldUnescaped 'Other Sites '
                        b(class: 'caret', '')
                    }
                    ul(class: 'dropdown-menu') {
                    li {
                        a(
                            href: 'https://kd3ee.johnflinchbaugh.com/',
                            target: '_blank',
                            'KD3EE'
                        )
                    }
                    li {
                        a(
                            href: 'https://photography.johnflinchbaugh.com/',
                            target: '_blank',
                            'Photography'
                        )
                    }
                  }
                }
                li {
                    a(
                        href: 'https://github.com/jflinchbaugh',
                        target: '_blank',
                        'GitHub'
                    )
                }
                li {
                    a(
                        href: "${content.rootpath}${config.feed_file}",
                        target: '_blank',
                        'Subscribe'
                    )
                }
            }
        }
    }
}
