Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639111;
	b=wNDRUFpeD9ihA4TF+FCBjPIHsiPVtDbZjVcGWbAyuBpKapP2o7ke28Qn2l7nAHwl6jzU
	 RyAGglOxG/z7eNC8D/+radWI9XLkPCCRZAogG/JZtTr0lJNq0SnpO2TaoWZ1KIf+gknDr
	 oTfKgDgYeq72p1UMzHWQWbPrQG2H57s37oWiIP51ZMkJ+thhLeiPuAuvqeBvpP3xCdkJy
	 ZQrd8/FlIj2PwIoruOZIgH/WtAoW/S1gF3PBf50Q5rsdcbhxcGjrHfsarxsZZ+teoUP+W
	 duQksv01o9OXllnWYGpbTv9B2GO6mDXjrUs+EVJPcvfGoMx/GiDozaqrisdbPtTTjcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jsif6vuRDuKPcatbn/NJ73XoEwznnhCJxbegcVl1V8w=;
	b=n0fscyJJinc/N4crhkC6Smg4P9sCqaz91QRIt0VPPSDhYOcuK83HOMRBczvXPtYhCUN9
	 IM0zTPv0wH5LgtaqEZYoMvhy7GQFm00MXx6MR/8ElTnrm25S7LxBb9wQJlafyAJOe8qrM
	 jWtNyJDmMp/SIrRANWWNphq9zuuR7aIqkvFvm8Nu1AMAmH/+XEoR0SlqV/dGEIQSMOgBa
	 AIS2CJCFpdtoKEYZcPy8UYX41d4at9jpn2E6AtR04oIsGpBf8+ZtXRI20B1cn7X/1S5Bo
	 2jG6PTVIXXMTsXDqLpVCDkIATImMX8+eILIwbNufRllu1vuLbH/fuEbTzuaD4C1XeUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtgzdcXp;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D20A5606A32F
	for <linux-watchdog@vger.kernel.org>; Sat, 19 Dec 2026 00:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D20A5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtgzdcXp
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5603d476bc8so28006211cf.1
        for <linux-watchdog@vger.kernel.org>; Fri, 18 Dec 2026 16:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797639110; x=1798243910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jsif6vuRDuKPcatbn/NJ73XoEwznnhCJxbegcVl1V8w=;
        b=DtgzdcXpQBd1NQ47sx/BCqjjchiNm+ouAKDpx1yACbcZMHf8Gw/jZuOb2KraKefvOa
         jFYojzn33N+sZBLqMttoUZj9SsuAxuaXVhIg19967PIPbAwJqIv85jO6xX9plQ7bwSzs
         oSuoH2+EtegTOfod0CJQB/AT/mwe6qSI9zdGcIb2TZr0dmYLWTpDKS2njwIdHBw1IbKy
         +29xTd3B/++jYIhk/Ytil6v9F1T0Ozw3bdcW3Mupn1rSqMXI9dQZtvSP3YAY5cbkX75c
         dhaEXuJsV2uvJFcWms1ZKNsIoftbzt9Q4yc2BywbIXA3Dx0ZGTaXimlqCTGTy7ue6lDE
         N11A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639110; x=1798243910;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsif6vuRDuKPcatbn/NJ73XoEwznnhCJxbegcVl1V8w=;
        b=enTwBVSlTglQz+Gui5VQARm++2+z1/3x2lt89wzb205xNErLtQUmqvjkIHxPAKZ2Jg
         AOyspQYDgGaw+nY7jvOldN4Joqj3W2i2yyU9qvgynbEztVK+YuYSPA2xz7lVO/hXKSwy
         432huiTlQijNU2uY6hgxrU+4CdqPtTMxkEBCwg2oJi63vddN0QIbvff/HGq9Y9Yb38NH
         eTSKLg5jxsDaPBzjjInbhSzrvICyOpfW6ap3fZ11qd4ocWlHTRtvnSmdHGTnhIxIOyPO
         5JEHigJaoAR7XEYpE9yKyDRUCrZk310PX2PtrseDdo0CWpua+CZv8PYBcvVPaiog7ol7
         SSWA==
X-Forwarded-Encrypted: i=1; AL+hErGjP7KfHh9b79EWrqIS+dBLP4cnKOH3j5puqIajf8w3u0C5rueFZcO+cd+Rh63qYbvprxAjJIHUD0wWhzFOQA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWgEycu2RmAFugfESctp3PEuLfPrppoqQnkfedvdlKBGdgm2Ze
	FsUK1Oy/wmpUEn6HoxmRbq1Zssx47OKL04hXJMK4GzMdHxS7fxrVkUHs
X-Gm-Gg: AZFdTZduGXCXfbPt+15QpZjnOdiP8AwUVRkl2ZP/AswExjx/wIw4ad0KjGiPYQTh6xo
	hnKiRN6JExT/5esiXZMtN5sNqxLALWdf6+M/o9wRP8DsfVhkkM03sMxnfyBMcB33RtfWTOG7fOv
	9UVG/hlohXxIqtU8lK9AZ8NGpuEmRkqy6SInYekHKfYgzLGD4Cz/buiZSSSQa+1SO8MEK1SIrS+
	RtbTnYZKsQuxgS5UVyFXuiwm0VbrLGxyqXNtvhOGSzrH8muXWFo/+R1fEt4iuyP0B+wxkjXMiOu
	ctUiXtWHWXqNL5k+Y2TLZYDRvugwkd4VcKN7rTBYl7KmYK4WASPsoM6vcCwpZfuqS2f+DgV7MRT
	xbAWk8ec9F8asHSO29hjZjIca+QSo7BD0CUO80y8dR6QYGzee1jXGgBLRoZOOm372miojyqI9eg
	CpkFqHLv4kVtmWEPuPRB2TtrqKGYnuA/PY7hrLUNy552ulzI/f5fHvdDAfCHeLtSvxRFp64FhX2
	3vibwEmG6Ig2Le+egFmB4FIVeMkPinziKWgh4pPowtgfJlOrLU3yngf8ivJk/DC+Xn8WYnIwfC7
	wgrPaexeZnBOrwtL1MnkrSivKzNaU/WlVEPgR3PeawjB3m5PUqYsR78R0fo81Eb/V14iAje3b+z
	A6XBJH803bNTVdLBVofhCoS/r3e0vVJQzmzFoxuufX+U7HRx4VioUQnQJ/44hjEutr97EL3nudA
	RP2e9l817edISRXwhIj98njL+qF2/jikveyJu60YsC
X-Received: by 2002:a05:622a:1390:b0:560:3c3e:3453 with SMTP id d75a77b69052e-5606a63cb90mr4014641cf.72.1797639109689;
        Fri, 18 Dec 2026 16:11:49 -0800 (PST)
Received: from [10.110.1.132] (pool-108-26-173-186.bstnma.fios.verizon.net. [108.26.173.186])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66bfb4sm1444861cf.19.2026.12.18.16.11.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 16:11:48 -0800 (PST)
Message-ID: <a9a96817-cd7e-4e33-aa98-c434373901b0@gmail.com>
Date: Fri, 18 Dec 2026 19:11:47 -0500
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
Subject: Re: [PATCH 0/6] arm64: dts: mediatek: add MT6835 and Motorola Moto
 Pad 2026 (sycamore)
To: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-watchdog@vger.kernel.org
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
 <uVxkJ1daXO59Ijfx6RkVn1sB0MmJF5gIKpwDC-XbWAtZykHkui4Y-WvagOhKJrIg11DdJM2aNlfqVYFHfabZYm4-JXYpF6ev4nngi9wBhB8=@protonmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <uVxkJ1daXO59Ijfx6RkVn1sB0MmJF5gIKpwDC-XbWAtZykHkui4Y-WvagOhKJrIg11DdJM2aNlfqVYFHfabZYm4-JXYpF6ev4nngi9wBhB8=@protonmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 12/18/26 2:52 AM, Roman Vivchar wrote:
> Hi,
> 
> On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org> wrote:
> 
...
> ...
> 
>> Bootloader notes:
>> Lenovo's build of MediaTek LK refuses to boot unless the DTB provides
>> certain nodes it expects (SCP, VCP, empty emicen/emimpu/emiisu nodes,
>> and /product_region). Because those do not describe mainline kernel
>> hardware, they are kept out of this series and merged at test time with
>> fdtoverlay [4], alongside a minimal placeholder dtbo overlay for LK's
>> dtbo partition (details in [5]).
> 
> If you want to stop LK from polluting dtb (with, say, their downstream
> properties or android cmdline parameters) you can replace it or shim
> with uniLoader or U-Boot. It should provide better experience than dtbo.

Thanks for the tip!

> 
>> Testing:
>> This tablet has no accessible UART and the minimal series has no USB or
>> display, so the series was tested headless with a small initramfs that
>> checks at 50 s uptime that:
>> - all 8 CPUs are online;
>> - systimer is the broadcast timer;
>> - both clusters enter the PSCI idle states;
>> - cpufreq exposes both cluster policies;
>> - mtk-wdt is bound;
>> - both PMUs are registered;
>> - sysfs cache topology matches the DT.
>> Then it reboots the (originally Android) tablet into fastboot at 70 s
>> on pass, or later on failure. It was observed that the tablet rebooted
>> into fastboot at 70 s confirming all checks passed (and mtk-wdt was
>> correct or the watchdog set up by LK would have restarted the device at
>> ~31 s).
> 
> That's an interesting way to test things. I wonder if simplefb works
> for this (unless you have a command mode panel).
[...]

Thanks for the suggestion. The panel is in video mode so simplefb does
work, but needs a non-upstreamable patch. LK reserves the framebuffer
as an ordinary reserved-memory region that arm64 refuses to ioremap(),
and LK halts if the DTB adds a nomap reserved-memory node overlapping
its own. So there's a hack early-boot patch to read the range LK passes
in /chosen (atag,videolfb-*) and mark it no-map before the linear map 
is built. All of this is of course not needed when there's a display
driver but that will come as a later series.

The interesting "headless" way to test probably is a remnant from my
frustration where LK kept halting until a specific set of things were
in the DTB and so on, so I asked a LLM work it overnight autonomously
by booting blind and catching the device at preloader to read the LK 
logs, and flash a new boot image to keep trying.

In hindsight, many of these quirks probably were already known, just
not to me :-)

Best regards,
Haipeng

