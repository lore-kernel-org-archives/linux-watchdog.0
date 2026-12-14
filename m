Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242771;
	b=yY2nmwd8pmjlUgGXuOWcuIhKiPIdUX4t8oVE4uG+wXLEqf1SJ/ch53wWTDMVHsyofnYr
	 rwFn++4QnifG5CsDaRCGMO8SarD8nYPID6ny1iMpXtXGY6HZA328DtKDRLk6hqPPHU4Cf
	 jLCHmP54CNHCniczUwCa3U6KsMQp6mXolV9ly30Vij0ferpJWNqK7IFlIibcTO4WzEQ9V
	 DnnSYu28aw/Vey+ccX4m1WPQiozex/0nDcIljQaj0YhAjtSjudai6QNT9QiudQYmzc3lR
	 sNfsX+xAsgoZVMXq5XYXvO8H23SqxVzmCHshUZ754946WkNboAqNHkuanttw83DD0Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242771;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=PL6D2eIdVxBmNet1iLMaQWtsvIlT1vDZLRgGFwactck=;
	b=ZzO0q/KhsyguIsZn1IzcxW/50Ydc9sIr9XqGvMO40q+X0Ho+6pehupS48WSVYTk+jaGn
	 mAEZn0/PST9ms727dleXWpVd67nImS5Tgij+0kU565+J6pZY9XIKggul1yaNRYtZxRZrT
	 p3WmmBMBHstDwYgs9YA9VwTpPZ37NZA+2VHhpyWLhitaHdVtrGiuHdmRfKD0S11SRwkAI
	 zBDUI5jNQ/g3rgXrQb9YK/OG3bP9+D4T9uocBmKihXlkoe98ITQIbdRf8m7GxfDIASJCQ
	 Mt3+XAfL3RgIp8ReukOU2I74WYLO+WpeE5KaH8LPK7fmecULanj+43i/vqidB7ULcBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YV3BCQkG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11854606A327
	for <linux-watchdog@vger.kernel.org>; Mon, 14 Dec 2026 10:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YV3BCQkG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FFEC1F00936
	for <linux-watchdog@vger.kernel.org>; Mon, 14 Dec 2026 10:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242770;
	bh=PL6D2eIdVxBmNet1iLMaQWtsvIlT1vDZLRgGFwactck=;
	h=Date:From:To:In-Reply-To:References:Subject;
	b=YV3BCQkGY6UuFH8EICqH2TPPwF4fa2m9ZVUotvV0LN5U9kPz2etbJVkcZdZIsXq9M
	 4vagp2ry42P25ONtQCS0MndbDm/D5SAqTRGMIuqU9VZN7QD+fcFCfxcEGxEEbPr9bN
	 fFXL+MLjfxO83y+RJUeLhGZ+6Z2VUrhT2p3/cV/JaHibvmUpqRE3ureJyoTtKtPyqp
	 jfMLclSh68z11Yr78zpO7YQg+XFVfg8EIeTKWC+AyteWDvTj7g4yLD+f8IfM9yCfr8
	 0UaWFEIVTxck+CYWy//XaZ3xmIXtfIrAetoaa6qMT/8GG84VQN+MDn103K9+lLlYTT
	 z9yh3bpcwPZdA==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id A82E71980047;
	Mon, 14 Dec 2026 05:06:08 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Mon, 14 Dec 2026 05:06:08 -0500
X-ME-Sender: <xms:j78fa6QmAzVWRkJA8u8BB3qKKIQTfDd3lrf3yynLGiDLpvC-KIZWMQ>
    <xme:j78fa6mfzRks1dGuRbfYKUAbWLxsxz0aGKE_cvsHwVr4YquWYSALzw4WmOWKUwqnu
    6XUD7JOfZSsnmfqusKyTeEm4BgDxwVRKioSEY2SCO6ifgYpEieM88hqKQ>
X-ME-Proxy-Cause: dmFkZTGLCKOdFSOMGE9JgNCCRQ3HrsZsRDr+oY/U1IzqfGnXpUh8GaJ1YtL1doLJmjRP2f
    6wj4eDVFPon70CdEqVdC4RnUg4Dt0rQPIVHjdifx9FSyGwC5dhtu1VhAZ8JmxvJ4xB2fmp
    ge0QNrRlv/o2sKTX3DFLEVeI1Rue3gaMS87ida1A3fumcOqRkBf69meDgjPKzOvJxfqxTp
    dsW3cw9Ecd20ilYwlZohPG0GL0nDCy8rPxzF9BHE12qZx62Z60KZlMkNxuas9RCizkCJou
    wY9qF07u0MwNIxSyru3YnJWjPB6xBZ0ZncBTgYriwCNYfSzH7O6jFk0OtCWq8+dFdshtsT
    zOYEqlZKql9OciEL4Y0QUsVP5nBhyDHMV24i75/pW4R8lfyYRv2tXe+6MqZVl83eEmVqGD
    KbzrW99IqylP/lfqxv+JvJiw9FqNURMBlq3taQsmnJOnnlbpTLBdxYSWQBQh8qx+lXUXk2
    Uowx59f9TSqTxxf8I0h2i5P/b8UxGsuPe7mI6YL8IMi8Kxp7cGy1FVcwRs1RlkFVualjqX
    m0/k3vpo/bPnO+wBaG+9OUdycW0zX0q4eenkcVcwGIms6JmzaHRBm68Az2tsrzkob6DKk8
    eaW7bLc9zD+NKDtPMVFUbGAHFmBOMLe5GLuW6fqWBLCPgdZVeh0UXBGVT6QQ
X-ME-Proxy: <xmx:kL8fa5n4Y3XKUXK7M43bC9tTlMS6zqtZWYbIk5fIKKarevJeqNKErg>
    <xmx:kL8fa5I6jkXGNirRaNCEU7pp0DavqmW7dD1bywqQApyqUbXFG_3mHA>
    <xmx:kL8fa-zOWtyIJQyUOSPxwbVp43hisIuQ3ipRZnIMKp4oFhqwRaL4gA>
    <xmx:kL8faxsa9IMEK499_DX_wBDemWgAjt0ppHmmeJ65F74ZzqyE8h4PTg>
    <xmx:kL8fa9tnxS3p4sfMKGEqDhYZ2NYIcT497WwZOZRi9Oa4SmuQxOmcwBWP>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id B40FF2F8005A; Mon, 14 Dec 2026 05:06:07 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AJ_bx-0ZWkDw
Date: Mon, 14 Dec 2026 11:05:34 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: sashiko-reviews@lists.linux.dev, linux-watchdog@vger.kernel.org
Message-Id: <6c24344b-d739-40c0-88fa-771c453c47d9@app.fastmail.com>
In-Reply-To: <sashiko-outbox-268241@kernel.org>
References: <20261214093753.18153-1-kaloz@kernel.org>
 <sashiko-outbox-268241@kernel.org>
Subject: Re: [PATCH] watchdog: octeon-wdt: fix the period on CN30XX
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 14, 2026, at 10:56, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] watchdog: octeon-wdt: wrong 0x80 divisor for CN30XX in
>   octeon_wdt_init()
> --
>
> commit 09bd9c5734a2fe492feb33e689344f6fd0d2edf3
> Author: Imre Kaloz <kaloz@kernel.org>
>
> watchdog: octeon-wdt: fix the period on CN30XX
>
> This commit sets the watchdog clock divisor to 0x80 for OCTEON CN30XX
> models in octeon_wdt_init().
>
>> diff --git a/drivers/watchdog/octeon-wdt-main.c b/drivers/watchdog/octeon-wdt-main.c
>> index d29a638998475..930c4a2180933 100644
>> --- a/drivers/watchdog/octeon-wdt-main.c
>> +++ b/drivers/watchdog/octeon-wdt-main.c
>> @@ -538,6 +538,8 @@ static int __init octeon_wdt_init(void)
>>  		divisor = 0x200;
>>  	else if (OCTEON_IS_MODEL(OCTEON_CN78XX))
>>  		divisor = 0x400;
>> +	else if (OCTEON_IS_MODEL(OCTEON_CN30XX))
>> +		divisor = 0x80;
>>  	else
>>  		divisor = 0x100;
>
> [Severity: High]
> Is 0x80 the right watchdog divisor for CN30XX?
>
> CN30XX uses the standard CIU1 watchdog block (CVMX_CIU_WDOGX()) driven by
> the unscaled core clock from prom_init(), where the 24-bit counter
> decrements every 256 (0x100) cycles like other CIU1 models.  Only CIU2
> (CN68XX) and CIU3 (CN78XX) changed the prescaler to 0x200 and 0x400.
>
> Halving divisor to 0x80 doubles timeout_cnt in octeon_wdt_init() and
> octeon_wdt_calc_parameters(), so the watchdog fires at twice the
> configured timeout (e.g., 120 seconds instead of 60).  On 500 MHz CN30XX
> parts it also reduces max_timeout_sec from 5 to 4, giving an 8s period.

The divisor is right for CN30XX. On a CN3010 (Netgear WNDAP330, 300 MHz)
the CIU_WDOG CNT field, read back while it runs, drops by about 2343750 per
second, which is one decrement every 128 clocks, not 256. With the old 0x100
divisor the watchdog interrupt fires every 2.5 s for the 5 s period the driver sets
up (8 interrupts in 20 s); with 0x80 it is 4 in 20 s. The clocksource on that board
keeps real time, so the factor of two is in the watchdog counter itself.


Thanks,
Imre
