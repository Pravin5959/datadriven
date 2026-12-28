WITH channel_analytics AS 
(SELECT DISTINCT channel,
       LEFT(sent_at, 7) AS msg_month,
       FIRST_VALUE(reply_to) OVER(PARTITION BY channel, LEFT(sent_at, 7)
                                  ORDER BY sent_at) AS first_recipient,
       FIRST_VALUE(reply_to) OVER(PARTITION BY channel, LEFT(sent_at, 7)
                            ORDER BY sent_at DESC) AS last_recipient                           
FROM chat_msgs
WHERE reply_to IS NOT NULL)

SELECT *
FROM channel_analytics 
ORDER BY channel, msg_month
