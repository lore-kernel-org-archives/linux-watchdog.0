Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876809;
	b=b6EYRfgmKrFLAqlPyMNenJaM5tigzLqJZj4blYqJtPPhKBUBypXrYHspeYcRM72TgHxv
	 kc1dVWIuxisqZnHz7zrkRz6wx+WyDH2AdCbBxXSI2zbYc4/n4MQGMS2Y0VuAOyMASiH0t
	 FCi9CuvV8u9AGNOaFqZOFR6BjF1aOHH0piM9D5O3gp+qy6TrpPYia5hbBoLRYqgTS91hA
	 5CuvasSkVvCGqYgA5+IiHtqr0+0pOQyj3yJ/VWPulo/qVDO8HAadcmcrBHjI0+CEgwjf1
	 qoPVnQHphutj+qnrcxkroE7BqZf6X/y4/yNflOYfb190mUPWMBi/FrbQh8/xm1FW6Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876809;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=pejG138IwztHOpOOsJrLWuxm3oxGTQy8iO5Ssli8zuI=;
	b=syuivNy8B4ODjPsiRjfqD6MV4GF6RX/wxDzBBZ/CktAH0F80u5slaTGoMJcFO3cxXQon
	 brLaXNvOuiMtNYbghcxte4udlVOeBgO6Hc1fqlq+4XJaTU/3DNZGTEY+lO+zZlpN2QHCY
	 MsJQdFG2ddrmyFDQvnNwKNkpIfVGp/H0lfbhrKaqyT2FQ+dP3DY5cl6/hotE0ca6y+HRJ
	 zOt+ORuULMRc3lLw9fyqXunu2W3BuACMxA064w/Jnav1g5GXQvldrmdDI//QGrathvjwh
	 AbFa6i6BQlQkdEDvohVsc28piIVm79xs1eMf1XhCyzgMVPdagAbjm49trRbgcowm9gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="PYL94I/A";
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A2B606A31D
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 04:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=PYL94I/A
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id bPhjxZrQ0X1kwbVk0x52mL; Thu, 10 Dec 2026 04:26:48 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bVjzxCid6kya2bVk0xuR46; Thu, 10 Dec 2026 04:26:48 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b1a2a08
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EghlhKP53gV0-EF5M7wA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=pejG138IwztHOpOOsJrLWuxm3oxGTQy8iO5Ssli8zuI=; b=PYL94I/A2jLv
	mpJE22ZqXBON0nHZ8KYI+qVXevhIBkEQyqe6bwfYYbRmC7VZD8TLRqkvs6NhQO8IHx0nzuhaXVd28
	1Q8HpbAptAhzm5Z6XpjYsOQsFRkar0I3Zt1jvOQaP4x2jw6UzD1UD7PXidDF6A9/LYxspX7EqabGQ
	p2upHL/TVoTMD3C8+hso72zcOy+iFUtcga3Fn3LGBSo14lUpLPbMWf5WynFPjWZ4XtvvkYEO6R2jh
	IGEesPkgdsH4lLVmURA7mssGdcdEySMz4FsX2LTeBphRUJWbs92IfXBNvSWRss/1insnosblsltiO
	BdxYjRWXDz8QrYSfYgIJ7w==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:53402)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbVjz-00000001cvk-2iSA;
	Thu, 10 Dec 2026 09:56:47 +0530
Message-ID: <51e89cd8-7aa8-4e6a-8470-c92786447a73@roeck-us.net>
Date: Wed, 9 Dec 2026 20:26:46 -0800
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] watchdog: ath79_wdt: convert to the watchdog core
To: sashiko-reviews@lists.linux.dev, Rosen Penev <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
References: <20261210032653.175241-1-rosenp@gmail.com>
 <20261210032653.175241-3-rosenp@gmail.com> <sashiko-outbox-260113@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-260113@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbVjz-00000001cvk-2iSA
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:53402
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLxwMHZUJ9F2MzudTpmoCbrAvMBspf50Z6fOYzi3KOtWg1ijfJBC8tx/utZ3iJYV6YSvjiAENLLwOcC94RWR4wwXi3op1ZGyMl1kI1UqEIXJ8I1dTBrl
 kyebnUTCmj8xH7cCzQmvQheYeuW2V0sVON2LjPSDxdt738mEFJ1UuZfQTozR7JaEm1hzSX1l+UJMMfrjyXHJRvLvQeDwVNzvQul6iDqua7+bUxzuq0E+pIyP

On 12/9/26 19:52, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] watchdog: ath79_wdt_probe() unconditionally pings
>    boot-enabled watchdog
> - [Low] watchdog: redundant ath79_wdt_set_timeout() skips pretimeout
>    invalidation
> --
> 
> commit c8ead65afb6cff991d31de86d5d70924e415be0b
> Author: Rosen Penev <rosenp@gmail.com>
> 
> watchdog: ath79_wdt: convert to the watchdog core
> 
> This commit converts the ath79_wdt driver from a standalone miscdevice with
> global state to the watchdog core framework with per-device state.
> 
>> diff --git a/drivers/watchdog/ath79_wdt.c b/drivers/watchdog/ath79_wdt.c
>> index 3c04fcd96beb8..4c73d32bf3b3e 100644
>> --- a/drivers/watchdog/ath79_wdt.c
>> +++ b/drivers/watchdog/ath79_wdt.c
> 
> [ ... ]
> 
>> +static int ath79_wdt_set_timeout(struct watchdog_device *wdd,
>> +				 unsigned int new_timeout)
>>   {
>> -	if (len) {
>> -		if (!nowayout) {
>> -			size_t i;
>> -
>> -			clear_bit(WDT_FLAGS_EXPECT_CLOSE, &wdt_flags);
>> -
>> -			for (i = 0; i != len; i++) {
>> -				char c;
>> -
>> -				if (get_user(c, data + i))
>> -					return -EFAULT;
>> +	wdd->timeout = new_timeout;
>>   
>> -				if (c == 'V')
>> -					set_bit(WDT_FLAGS_EXPECT_CLOSE,
>> -						&wdt_flags);
>> -			}
>> -		}
>> -
>> -		ath79_wdt_keepalive();
>> -	}
>> -
>> -	return len;
>> +	return ath79_wdt_ping(wdd);
>>   }
> 
> [ ... ]
> 
>> +static const struct watchdog_ops ath79_wdt_ops = {
>>   	.owner		= THIS_MODULE,
>> -	.write		= ath79_wdt_write,
>> -	.unlocked_ioctl	= ath79_wdt_ioctl,
>> -	.compat_ioctl	= compat_ptr_ioctl,
>> -	.open		= ath79_wdt_open,
>> -	.release	= ath79_wdt_release,
>> -};
>> -
>> -static struct miscdevice ath79_wdt_miscdev = {
>> -	.minor = WATCHDOG_MINOR,
>> -	.name = "watchdog",
>> -	.fops = &ath79_wdt_fops,
>> +	.start		= ath79_wdt_start,
>> +	.stop		= ath79_wdt_stop,
>> +	.ping		= ath79_wdt_ping,
>> +	.set_timeout	= ath79_wdt_set_timeout,
>>   };
> 
> [Severity: Low]
> Does ath79_wdt_ops need a .set_timeout callback?
> 
> When wdd->ops->set_timeout is set, watchdog_set_timeout() skips clearing
> wdd->pretimeout when wdd->pretimeout >= wdd->timeout.  Under
> CONFIG_WATCHDOG_HRTIMER_PRETIMEOUT, lowering the timeout leaves a stale
> pretimeout in UAPI reads and silently re-arms it if timeout is raised.
> 
> WDIOC_SETTIMEOUT also calls watchdog_ping() immediately afterward, so
> this duplicates the WDOG_REG_TIMER write.  Omitting .set_timeout while
> keeping WDIOF_SETTIMEOUT lets the core update wdd->timeout, clear
> out-of-range pretimeouts, and ping once.
> 

Correct.

> [ ... ]
> 
>> +	if ((ctrl & WDOG_CTRL_ACTION_MASK) == WDOG_CTRL_ACTION_FCR) {
>> +		/* reload the timer with our timeout and let the core ping it */
>> +		ath79_wdt_ping(&wdt->wdd);
>> +		set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
>>   	}
> 
> [Severity: Medium]
> Should ath79_wdt_probe() skip calling ath79_wdt_ping() here?
> 
> With CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED=n or
> watchdog.handle_boot_enabled=0, this overwrites the bootloader's
> WDOG_REG_TIMER countdown with the 15 s default.  If the bootloader armed
> a longer countdown for userspace startup, this can trigger an early reset.
> 
> WDOG_REG_TIMER is also modified even if devm_watchdog_register_device()
> later fails.  watchdog_cdev_register() already schedules an immediate
> ping when handle_boot_enabled is set and leaves the timer alone
> otherwise, so setting WDOG_HW_RUNNING without pinging should be enough.
> 

Also correct (unless there is a special reason to keep that, which should
be documented).

Thanks,
Guenter

