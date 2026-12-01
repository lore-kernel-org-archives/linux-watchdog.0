Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154284;
	b=LKKvEqGXWtTiy5LAX773DvRX3C/wxg/QchcMB88H6JFOkXuVqkDV77IrRi9pfvPpFjlb
	 8Fs7FytvD/ZcWTlJ+Fp4R/ckWm+lEZHk/Xgdu57Y7NGFyeR345I2+O4Dc7oCBsrr5BLwt
	 9a+oq7ot5VZ7nthsxxYF8IGgkpwPZv4pNNuW6zi+GbSyaE3M8R5rWomJFRLflYvmTcWTm
	 +0I8YND+oSeGgkwXmFmur3hhlpB5D2taooHa4aBC8n3uO6MjjUjuZWmgYZkjIvQ89MDWY
	 neg3g4yN5BQbUGzHrQrgmwmkyg9Jrp7Ubtxv0rar/E4sFZYMMhXP3aCcvgy4MNozkFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154284;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=0HNJQbCiUscf9CGahkTFucuhC1Aa6+UWYRXWkJR/J6M=;
	b=WSMEVjhfUDLlQ0BQTaJcphrkMdB3InpKp5Hj/fVR8K95mccZmQ7PVxxuOhiwutAeau7D
	 nIeWJ9T2O6cygfUX47kx/3wP4PS13EaSPMd0n2sklu+dmAzS8AM79fgy+xP9fqO8MXNtF
	 II6TePKzetbQMlr3Ov/fwcwXz9x4omlehkx1a+qopJks69o0cIELG9Vl4hJkAfxuUzPuO
	 aCsClC4+xz/n5tQyWhtHqpqu26NSEMbjXEgMfFEICGblFaMhIHIvcAphbNWLPYSOYfV2M
	 5gx9IjoQR4ZNWBUQu4Wd+lTdnychE6xoQToet5EkQ/sYABJgYVvPePY+/y89w4wcxYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0SVeqD1w;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496FD606A31A
	for <linux-watchdog@vger.kernel.org>; Tue,  1 Dec 2026 19:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 496FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0SVeqD1w
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id YRFWxZR1K4vCDYTmNxKbDe; Tue, 01 Dec 2026 19:44:43 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YTmMxfcXluJrPYTmMxFFVO; Tue, 01 Dec 2026 19:44:43 +0000
X-Authority-Analysis: v=2.4 cv=WLZ/XmsR c=1 sm=1 tr=0 ts=6b0f23ab
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=1XWaLZrsAAAA:8 a=pGLkceISAAAA:8 a=_jlGtV7tAAAA:8 a=FEOlrjFwxOxTNPX0PKkA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=nlm17XC03S6CtCLSeiRr:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=0HNJQbCiUscf9CGahkTFucuhC1Aa6+UWYRXWkJR/J6M=; b=0SVeqD1wFNXF
	xyxBLmx4fdj57c4NzjEbc93yr+NUJh3Ofmkf5bj8Yl2jniSUL1XZlfeFNEI736LN6JCCPb29dcRcK
	FIVzpTAmKjOMEuKD6nRjUFAk1Bqzk8w9pcUTENBSQl1SLlnr9a1QnZxJUd9hV87+hc8YgO6Gv+tQf
	GgDA9Z94WqIoUlvPvajrOYNkN2uYoYGCR/yEMeO6AAfwc6W2sIPOWGBDdIXM0f2lIeJtRE7LYvPOL
	bdHir1CgUn4zw0OQ1rGbCJgLhe4r3TKL3LTgzfvuTLm3BDmr74KzhEF8Q2qBRLkmOnnHcnDL3N5zR
	Q4TOMcJz85oGS92QRO1ssQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:47052)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYTmM-00000001VES-0hCM;
	Wed, 02 Dec 2026 01:14:42 +0530
Message-ID: <0cb20041-13a2-4b10-a019-facefe8d18ee@roeck-us.net>
Date: Tue, 1 Dec 2026 11:44:40 -0800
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
Subject: Re: [PATCH 2/5] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in
 watchdog_ops
To: Ian Rogers <irogers@google.com>,
 Matti Vaittinen <mazziesaccount@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
 Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
 Lee Jones <lee@kernel.org>
References: <20261130225410.98349-1-irogers@google.com>
 <20261130225410.98349-3-irogers@google.com>
 <91a23265-b2ae-4ed0-9593-d31d19a62b72@gmail.com>
 <122533eb-1d79-44d9-85c2-5b7977f02f08@roeck-us.net>
 <CAP-5=fW841OMppUnPFhQHruMJdgJvKQtbCN9SPCp_kDrwu3z5g@mail.gmail.com>
 <58ddcba6-d1be-4c4c-987d-eb7170dc716b@gmail.com>
 <CAP-5=fX4D3__103FD=LFoUF1khdGEWthehyUi-GvS-=AbtYtyA@mail.gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <CAP-5=fX4D3__103FD=LFoUF1khdGEWthehyUi-GvS-=AbtYtyA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xYTmM-00000001VES-0hCM
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:47052
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 13
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGNCzMEiMddjogfnUCzsllDFI5LLytZQvKEg98LVfDTbOg4X5dckZWaLOZw8gCvBMtAXADnRRHupHRDQeeewT+Ap76/cx1yuRJhezlega1AaJYAUXnFu
 zVsfUgSyjs+L7rSZYMMOUne+cRa/DjEBkcz0UsuiqyJ53jEctj9UkTXt2GRUq4Ck6gNGOaLGIuJV1cTVJvgy89/Xle7sFpRrpXGcubIcLSTQPc2iuYb8VP8m

On 12/1/26 10:02, Ian Rogers wrote:
> On Tue, Dec 1, 2026 at 9:43 AM Matti Vaittinen <mazziesaccount@gmail.com> wrote:
>>
>> On 01/12/2026 19:19, Ian Rogers wrote:
>>> On Tue, Dec 1, 2026 at 8:19 AM Guenter Roeck <linux@roeck-us.net> wrote:
>>>>
>>>> On 12/1/26 00:03, Matti Vaittinen wrote:
>>>>> On 01/12/2026 00:54, Ian Rogers wrote:
>>>>>> watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
>>>>>> watchdog driver module from being unloaded while /dev/watchdog is open,
>>>>>> and watchdog_release() calls module_put(wdd->ops->owner). Because
>>>>>> try_module_get(NULL) succeeds without incrementing any module reference
>>>>>> count, omitting .owner = THIS_MODULE allows the module to be unloaded
>>>>>> while the watchdog character device is open.
>>>>>>
>>>>>> Set .owner = THIS_MODULE in bd96801_wdt_ops, found with Clang's
>>>>>> require_explicit_initialization attribute.
>>>>>>
>>>>>> Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
>>>>>> Signed-off-by: Ian Rogers <irogers@google.com>
>>>>>
>>>>> Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
>>>>>
>>>>> Thanks a lot!
>>>>>
>>>>> This made me wonder, would it be possible to do some macro-magic so the .owner was automatically set upon driver registration to wdg-core, when driver is built as a module?
>>>>>
>>>>
>>>> Possibly, either by defining a macro such as DEFINE_WATCHDOG_OPS,
>>>> or by moving ownership out of watchdog_ops (no idea though if/how
>>>> that might work, and it sounds complicated).
>>
>> I was thinking something like renaming
>> devm_watchdog_register_device() to
>> __devm_watchdog_register_device()
>>
>> and adding a macro
>> #define devm_watchdog_register_device(...)
>>
>> which fills the .owner with THIS_MODULE and calls the
>> __devm_watchdog_register_device().
>>
>> Not sure how big of a hassle that would be though.
>>
>>>>
>>>> It might be simpler to just add a check into the watchdog core
>>>> and ensure that the owner is set when a watchdog is registered.
>>
>> I was considering this but if I understand it right, omitting setting
>> the .owner is legitimate when driver is built-in. I couldn't figure out
>> how the core could check if driver doing the registration was built as a
>> module.
>>
>>>
>>> Hi Matti, Guenter,
>>>
>>> Thanks for the review and for applying the series (and fixing up the
>>> extra Fixes tag on patch 1)!
>>>
>>> For preventing missing .owner in struct watchdog_ops going forward:
>>> __must_init (wrapping Clang's require_explicit_initialization attribute)
>>> just landed in driver-core-next / linux-next for v7.5:
>>> https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.com/
>>>
>>> Once that reaches v7.5-rc1, adding __must_init to
>>> struct watchdog_ops::owner will catch any driver that omits .owner at
>>> compile time on Clang 20+, including built-in or unprobed drivers where
>>> a runtime check on registration wouldn't catch a NULL owner. I can send
>>> that one-line follow-up patch once the macro is in mainline.
>>

Please do, and while at it please also mark `start` as mandatory.

>> Does this work if there are drivers which can't be build as modules, and
>> which are omitting the initialization (assuming that's allowed)? If yes,
>> I am all for it. Do you know if there is a gcc equivalent?
> 
> Sadly there isn't a gcc equivalent yet. With __must_init you can't
> omit the initialization but you can initialize to NULL, which at least
> requires a conscious decision that you want to omit the
> initialization. You can use __must_init on structs in kernel and
> module code.
> 

I am really not concerned about watchdog drivers which must be built into
the kernel. AFAICS there are two of them. One (MPC5200_WDT) is not using
the watchdog subsystem, and the other (RTD119X_WATCHDOG) already initializes
.owner. THIS_MODULE is NULL for drivers built into the kernel, so
the worst additional burden on driver developers would be the need
to explicitly add ".owner = THIS_MODULE," to the driver.

Thanks,
Guenter

