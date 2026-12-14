Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281567;
	b=sTr7gFFiclkHB3QozfgRsVC5xfQQWYDUucdJGh/V+LOl+/IOjIe+SZYmOAJfqoDsjUhn
	 3cAuZZz0TRqctEqTRCSLwcDwNuS/v6o9O7LTYdiYnwuRi/4c6jHX/X8IwGvXcsGtewws6
	 ayhLQV3vyMNzh9H82I3cScpF3UhswD8WKYjkDG4n2fSVs5kLMJC5aa2OsGqidXc7vJDa3
	 lAf9j2Hke50HSikizMo6fK5VI/wjJVehXyQuoursoEE1plU96jxyKHrAIdo8idqoEH/ej
	 aj4hIGklu4AE9BPhV1yoKlkXHP4v2brC7aD/toxwEaRACmXG8O7ckfDnkJDe5/cHFDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281567;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=4t3RzClknk/XAEH2kBklGyAeNImdHeETtepD9+DZCjk=;
	b=KDquiD7RLwQmpeOT3gIYllw7C1VGb1PGb8nVzCaiU20MaEo5nc9jbAuIK0LkcTb7Vz7d
	 DUAhsz/fhGl/aPGU0fZZ/Ia48CguH3121ZBMJ6wlQPaUf6qd4Vhw5XtQAUbBX+aWnrFvO
	 zCoLQ9Kjm+xxXz2Y/l0nsNu8avmWGfT8qpC06xMFn2OBJk7alOnlUa3dciPEf0hzl0W9q
	 EWirpHwFr4l3lkmvlYlW0N+IITukihQh20C311y8r0IYaorVyuN51fruugZ857z0ZIzOL
	 cd8lQTFiHx2p/mAmxxhSSLX34dCNe0XDZzzC+9RlFWdovSQJ8merWhJl16Yfp/iAccA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfPnHarV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B343A606A339
	for <linux-watchdog@vger.kernel.org>; Mon, 14 Dec 2026 20:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfPnHarV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BDC21F01564;
	Mon, 14 Dec 2026 20:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281567;
	bh=4t3RzClknk/XAEH2kBklGyAeNImdHeETtepD9+DZCjk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=CfPnHarVbJuKAZdS4sKeR7x2Z3McN5RCWpmr8FLOhQT/b1fN9cfzmQ47jY/fIMhsK
	 c8OX0+Y0qK2uZt6FQ3wkHZHK/8l7lA2qjvWM9OXWyU6sgJDNNjpzx9UsC7sIx/Kpq1
	 elBw9DFs/ii+qjttEzoc9c4FhWRwM6Q7WbwE7vkMctW1q6u0GuPDJp7611L0JeC4O2
	 hc6+LU9Hr+GdnDS2gO86j7ajKD4XmqzIaqg24qZGJaAesOfzowvSTzxSf9PGioiiDo
	 2EyARGUlDccmiHmS7vuRMdnECh0wvlUruNe7XsLS4y4jyoFT1gr+FL4YKlHKv0CPTA
	 yAG/pfPWtC+7Q==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 6F7DE198003A;
	Mon, 14 Dec 2026 15:52:45 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Mon, 14 Dec 2026 15:52:45 -0500
X-ME-Sender: <xms:HFcga7D-JQhvA2uj80TICWUb-RCyJrkSCAnr-9QF87d6ikz1WIPCnA>
    <xme:HFcga8VkzuBeRotqxo41HysvD8T7LtKCSqbGTZJzWx0GtttxkREF11_piro18qVnE
    7ATlZYxHOfZgCinfiRLKXzKFkhpxuFBkHUL8TwIZTJyhRJpZ4XxeRU>
X-ME-Proxy-Cause: dmFkZTEh5SgmghmgJ7DomOz3d9bDLUj07JWIdFUeVPfqodHIjU6I2wtkuUheqG3iuNqKBb
    ksbC/FvTjL1AJQvB+Zhf/C3rzOC6A02y5rp7bJTTbT2k76nifTuypxEqEItXqf+O7T6XWU
    A9K7XhgfIJS3/UOeWoEcw2JiqIHR0/ynf3BraMWhX8JxCYh7qnScTmpQwdd26jKPJz0gZH
    OF9gisk/Fx5j3ZvRyY1sGIlHun5d7PibTOdtEsZV9Rcr0T8POCcvJwaG/TmIpee4NZIodx
    /zz7DvgEbThEsfvvTd2RTvmWY0lN8g2t38boam68vrnsrPUjUdfXhixQ4y4I9mDcOpeNJF
    oSue56q2RmuNrzPUFhDlzG3w0vu2ASiNZogysSCZw9DSNUtJWDn7wbDJduPyCdEU+tAsw3
    gzNjSC/HHJf4U5P1HlHhAgBXSWcJLK1ylNs8vHJzrE2cxWTr5ouZxTu6nrbF5+rBL2/VSY
    vSOkW8WIuwcMfsRBOCNjZnsiMot5SR0htj0dTJlx9XNyzRDom1+DyxQigSYFara2afya08
    R7P8ULEThRGfSPWZSGoj2tqCdENvqO9vgsPkkafyo8dwKZLzF3Tdx1VHouHN9nNSNj2fZT
    Kae2j+GhDoHyI9sB/j4xSe7hU+zbb4fgsEyGVCnSGxZvmXmoIIWQdOHUalAg
X-ME-Proxy: <xmx:HVcga8nP_tHhhVFU4d_33CiIu96Kp98ZYYjnRkfAsYno1kag_hbL-g>
    <xmx:HVcga7-PCj7qC9oEKUX2sr2oOHML-a0KwvGqaT-hWbAOpQvNUfzgTg>
    <xmx:HVcgaynYi3tA89vISN0c0u3M6PezSDZDoE8_9baBgAxxJPnhvxmGXA>
    <xmx:HVcgaw2gunXvZ0kxgY5MCR_URasHyvsunPy8fnLSucaMA5soUHl2Bw>
    <xmx:HVcga1rhJwx4ABrkF3ArRkk7hZNq2oIsoggP6mOe9T6uRD4IMMe_8piw>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id EAB5B2F8005A; Mon, 14 Dec 2026 15:52:43 -0500 (EST)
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
Date: Mon, 14 Dec 2026 21:52:22 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Guenter Roeck" <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, linux-watchdog@vger.kernel.org
Message-Id: <a58dba6f-5452-4d4d-b156-a28a33e53ff8@app.fastmail.com>
In-Reply-To: <2ba7685c-e084-40e7-be45-18653fec1b78@roeck-us.net>
References: <20261214093753.18153-1-kaloz@kernel.org>
 <sashiko-outbox-268241@kernel.org>
 <6c24344b-d739-40c0-88fa-771c453c47d9@app.fastmail.com>
 <2ba7685c-e084-40e7-be45-18653fec1b78@roeck-us.net>
Subject: Re: [PATCH] watchdog: octeon-wdt: fix the period on CN30XX
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Guenter,

On Mon, Dec 14, 2026, at 18:55, Guenter Roeck wrote:
> On Mon, Dec 14, 2026 at 11:05:34AM +0100, Imre Kaloz wrote:
>> On Mon, Dec 14, 2026, at 10:56, sashiko-bot@kernel.org wrote:
>> > Thank you for your contribution! Sashiko AI review found 1 potential
>> > issue to consider:
>> > - [High] watchdog: octeon-wdt: wrong 0x80 divisor for CN30XX in
>> >   octeon_wdt_init()
>> > --
>> >
>> > commit 09bd9c5734a2fe492feb33e689344f6fd0d2edf3
>> > Author: Imre Kaloz <kaloz@kernel.org>
>> >
>> > watchdog: octeon-wdt: fix the period on CN30XX
>> >
>> > This commit sets the watchdog clock divisor to 0x80 for OCTEON CN30XX
>> > models in octeon_wdt_init().
>> >
>> >> diff --git a/drivers/watchdog/octeon-wdt-main.c b/drivers/watchdog/octeon-wdt-main.c
>> >> index d29a638998475..930c4a2180933 100644
>> >> --- a/drivers/watchdog/octeon-wdt-main.c
>> >> +++ b/drivers/watchdog/octeon-wdt-main.c
>> >> @@ -538,6 +538,8 @@ static int __init octeon_wdt_init(void)
>> >>  		divisor = 0x200;
>> >>  	else if (OCTEON_IS_MODEL(OCTEON_CN78XX))
>> >>  		divisor = 0x400;
>> >> +	else if (OCTEON_IS_MODEL(OCTEON_CN30XX))
>> >> +		divisor = 0x80;
>> >>  	else
>> >>  		divisor = 0x100;
>> >
>> > [Severity: High]
>> > Is 0x80 the right watchdog divisor for CN30XX?
>> >
>> > CN30XX uses the standard CIU1 watchdog block (CVMX_CIU_WDOGX()) driven by
>> > the unscaled core clock from prom_init(), where the 24-bit counter
>> > decrements every 256 (0x100) cycles like other CIU1 models.  Only CIU2
>> > (CN68XX) and CIU3 (CN78XX) changed the prescaler to 0x200 and 0x400.
>> >
>> > Halving divisor to 0x80 doubles timeout_cnt in octeon_wdt_init() and
>> > octeon_wdt_calc_parameters(), so the watchdog fires at twice the
>> > configured timeout (e.g., 120 seconds instead of 60).  On 500 MHz CN30XX
>> > parts it also reduces max_timeout_sec from 5 to 4, giving an 8s period.
>> 
>> The divisor is right for CN30XX. On a CN3010 (Netgear WNDAP330, 300 MHz)
>> the CIU_WDOG CNT field, read back while it runs, drops by about 2343750 per
>> second, which is one decrement every 128 clocks, not 256. With the old 0x100
>> divisor the watchdog interrupt fires every 2.5 s for the 5 s period the driver sets
>> up (8 interrupts in 20 s); with 0x80 it is 4 in 20 s. The clocksource on that board
>> keeps real time, so the factor of two is in the watchdog counter itself.
>> 
>
> Not knowing anything about this board / CPU, I asked AI (Gemini Neon) to
> evaluate it. Below is its answer. Please have a look, especially at the
> suggested follow-ups at the end.

Thanks for digging into it, the eclock question is a fair one.

On this board the reported clock is right, and two things show it
independently of the watchdog. The 8250 divisor is computed from the
same octeon_get_io_clock_rate() (300 MHz), and the console runs at a
real 115200 that the host decodes; with a clock off by two it would be
garbage. And the printk timestamps of console-bound lines match their
length at 115200 to within a few percent, so the CvmCount clocksource
at 300 MHz keeps real time.

Against that time base, with the unpatched driver (granularity 5 s)
the watchdog interrupt comes every 2.5 s, 8 in 20 s, which is the
24 per minute case in your list. With 0x80 it is 4 in 20 s. The CNT
field read back while it runs drops by about 2343750 per second,
which is 300 MHz / 128.

On scope: OCTEON_CN30XX matches the CN3010 and CN3005 (0x000d02xx),
not the CN3020, and the CN3010 is the only one of those I have. I'm
happy to send a v2 that says it was measured on a CN3010 and spells
out which parts OCTEON_CN30XX covers.


Thanks,
Imre
