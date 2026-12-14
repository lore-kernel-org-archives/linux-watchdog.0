Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272830;
	b=5AKeWf4gEgaCjWLE37CSRTKyfPQpJ/9dQGUz0aPA/NjooPWz62XLsRqDqiOW2wekv1wO
	 9A6seyrRY8Tb0ffu+KJ+3gvtQlHdYgcCOgCXN0NGKUnYgC3rZEzNZA58yYqROMeUhtJkR
	 BPx/I5b2SrsNamAFikO6LX0kERC+gPFrdnS0INKA913jSpVe4/bsX4cu8YJDA4VIf5wDg
	 vlRwDAV8ZMKF4NXaV8wmIRQ8HCwxE6+z+71HEViNcCV1PxjnY1xRzx4CX9B8F1m/Okv1L
	 aV24dUdItxma6GvvTaZ/jA6s7BN7myBJeueG8Z97KjSTqtcaZs0165IBkxEwIbQNipQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272830;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=NO+CLdpiOSFfiKA5XsR/410WlFJXbDLnfESvLM3TKFw=;
	b=iFtxt8B41fNbjJwIxaOcVclPsxy/NJnAUqJH1/QqA1cfM9JWeNMt49aU7hSSdjYCsDX8
	 b5tib6RiLl2u6yIygMx0l7A9BK+rBOKywEAEm+qgrqp+r9RF7C9IepQMSOamVKuBjgrL0
	 wivn0P10sO2yFeWX4QJep9rsiYVhMWeIHPJapM90oOjJsoWXxAYO1PhfPk/ECJotU/q7f
	 ZlZwEO0/ToSVgbvJ03lcWbnWZ+fQZEQoL46nee+tH2XAgCWQGeOmPf1KlG83fVt8GWgps
	 Oxqoxqyfa+t3xpU38p1dtvR05W4TrHCZItjJajosXkoUnAyBd8kIyHzUwB6pwbOy8dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=qMnoDjZr;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECA1606A321
	for <linux-watchdog@vger.kernel.org>; Mon, 14 Dec 2026 18:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ECA1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=qMnoDjZr
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id cxELx1ZPGAR1idAlRxPlA0; Mon, 14 Dec 2026 18:27:09 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dAlQxCRIXZHbudAlQxS3Id; Mon, 14 Dec 2026 18:27:08 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b2034fd
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=xIrb1yMjnymGa9boBhoA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=NO+CLdpiOSFfiKA5XsR/410WlFJXbDLnfESvLM3TKFw=; b=qMnoDjZrpNAy
	D7J96AN36sFJy3qXzDVhSjYNyCnLtdF3F1E10Ru5yGjV4RcsDAkdM4G3AVwH/pKx5Z1VQi52tXlUp
	mRSbAqQcZZTX3nYBjxe38+kKUX42ZOlRKw3SFSHL9hk3up4fetoShnaarCmrIJYpPAU7QpzjgzmZT
	cqH4wbp/5xRCE/67j+qOgDRRhMZKHAuXEqrGy+v0gLocWxLjiuL8PicovKOHh0UvWt2Ae2/1JaKVE
	d+cOWT3M1pkZcu0FdlZDKaII1D6Uhw9qVsJcg9gMjrGxYWdIuw9p47y/AdrrUHX14lGBdML3Edscn
	8/J2zyF98kJS/2wEuEo9qQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:50182)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdAlQ-00000003Dkh-1AGA;
	Mon, 14 Dec 2026 23:57:08 +0530
Message-ID: <226c0702-6239-4974-aeb0-24ad1bed460d@roeck-us.net>
Date: Mon, 14 Dec 2026 10:27:07 -0800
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
Subject: Re: [PATCH] watchdog: sp5100_tco: stop active timer across system
 sleep
To: sashiko-reviews@lists.linux.dev,
 Andrei Rusu de Castro <arc@empyreal.works>
Cc: linux-watchdog@vger.kernel.org
References: <20261214-sp5100-tco-sleep-4e81b2c9@empyreal.works>
 <sashiko-outbox-269223@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-269223@kernel.org>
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
X-Exim-ID: 1xdAlQ-00000003Dkh-1AGA
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:50182
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 32
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfL+wvnz99qcOMMZfV54e/tm8OQDZVGdVJQle+l8c8AH5gtg8VseI+BYzydOrzB20UomNyyopwW4mn2of5rxdAWys9uzrstrp76oHeIJ/wLAwGCt6BPK5
 AIFeJ+bxZXunFZ+gPwUI00L7AMMek+LwIzPBXmZNgfZh7iumz6DTZ/QjRwYqzJ3AnCc1cV88HHE7tLdlepn8qDQ2MqsGtcRG9QKfBjdZl5poQyBD1kC6BCHs

On 12/14/26 10:07, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] watchdog: sp5100_tco: sp5100_tco_resume() omits non-efch_mmio
>    PM re-enable
> - [Medium] watchdog: sp5100_tco: sp5100_tco_reenable_mmio() ignores
>    errors on resume

Looks like real issues to me. Please address.

Thanks,
Guenter

> --
> 
> commit 4cffebfab03d68bb76615be8dd42491f17d30cc6
> Author: Andrei Rusu de Castro <arc@empyreal.works>
> 
> watchdog: sp5100_tco: stop active timer across system sleep
> 
> This commit adds system-sleep suspend and resume callbacks to sp5100_tco so
> an active watchdog timer is stopped before sleep and reconfigured and
> restarted on wake.
> 
>> diff --git a/drivers/watchdog/sp5100_tco.c b/drivers/watchdog/sp5100_tco.c
>> index 96ff3c5d116e3..c841eb7f680f9 100644
>> --- a/drivers/watchdog/sp5100_tco.c
>> +++ b/drivers/watchdog/sp5100_tco.c
> 
> [ ... ]
> 
>> +static void sp5100_tco_reenable_mmio(struct device *dev)
>> +{
>> +	void __iomem *addr;
>> +
>> +	if (!request_mem_region_muxed(EFCH_PM_ACPI_MMIO_PM_ADDR,
>> +				      EFCH_PM_ACPI_MMIO_PM_SIZE,
>> +				      "sp5100_tco")) {
>> +		dev_warn(dev, "Memory region 0x%08x busy, timer not re-enabled\n",
>> +			 EFCH_PM_ACPI_MMIO_PM_ADDR);
>> +		return;
>> +	}
>> +
>> +	addr = ioremap(EFCH_PM_ACPI_MMIO_PM_ADDR, EFCH_PM_ACPI_MMIO_PM_SIZE);
>> +	if (addr) {
>> +		efch_update_pm_reg8(addr, EFCH_PM_DECODEEN, 0xff,
>> +				    EFCH_PM_DECODEEN_WDT_TMREN);
>> +		tco_timer_enable_mmio(addr);
>> +		iounmap(addr);
>> +	}
>> +
>> +	release_mem_region(EFCH_PM_ACPI_MMIO_PM_ADDR, EFCH_PM_ACPI_MMIO_PM_SIZE);
>> +}
> 
> [Severity: Medium]
> Should sp5100_tco_reenable_mmio() propagate errors to sp5100_tco_resume()
> instead of returning void?
> 
> If request_mem_region_muxed() or ioremap() fails (the latter without even
> logging a warning), or if firmware locks EFCH_PM_DECODEEN_WDT_TMREN clear
> (which sp5100_tco_setupdevice_mmio() checks by reading the register back),
> sp5100_tco_resume() still programs tco->tcobase and returns 0.
> 
> When tco->tcobase maps EFCH_PM_WDT_ADDR with decode off, writes are dropped
> while the PM core sees a successful resume.  On the alternate ACPI MMIO
> window, skipping tco_timer_enable_mmio() risks starting the timer without
> 1-second resolution and triggering an immediate reset.
> 
> sp5100_tco_resume() also skips the SP5100_WDT_DISABLED check that
> sp5100_tco_timer_init() performs on SP5100_WDT_CONTROL.  Returning an error
> from sp5100_tco_reenable_mmio() and checking SP5100_WDT_DISABLED before
> programming tco->tcobase would report these failures to the PM core.
> 
>> +
>> +static int sp5100_tco_resume(struct device *dev)
>> +{
>> +	struct sp5100_tco *tco = dev_get_drvdata(dev);
>> +	u32 val;
>> +
>> +	if (tco->tco_reg_layout == efch_mmio)
>> +		sp5100_tco_reenable_mmio(dev);
>> +
>> +	val = readl(SP5100_WDT_CONTROL(tco->tcobase));
>> +	if (action)
>> +		val |= SP5100_WDT_ACTION_RESET;
>> +	else
>> +		val &= ~SP5100_WDT_ACTION_RESET;
>> +	writel(val, SP5100_WDT_CONTROL(tco->tcobase));
>> +
>> +	tco_timer_set_timeout(&tco->wdd, tco->wdd.timeout);
>> +
>> +	if (watchdog_active(&tco->wdd))
>> +		return tco_timer_start(&tco->wdd);
>> +
>> +	return tco_timer_stop(&tco->wdd);
>> +}
>> +
>> +static DEFINE_SIMPLE_DEV_PM_OPS(sp5100_tco_pm_ops, sp5100_tco_suspend,
>> +				sp5100_tco_resume);
> 
> [Severity: Medium]
> Does sp5100_tco_resume() also need to re-enable PM and PCI watchdog registers
> for the sp5100, sb800, and efch layouts?
> 
> DEFINE_SIMPLE_DEV_PM_OPS wires sp5100_tco_resume() for S3 and S4 restore on
> all layouts.  At probe, sp5100_tco_setupdevice() calls tco_timer_enable() to
> set 1-second resolution, clear the disable bit, and enable MMIO decode (plus
> PCI config decode on sp5100, which has no pci_driver to restore it).
> 
> Here, only efch_mmio re-enables PM registers on wake.  If S3 or S4 resets
> those registers on sp5100, sb800, or efch, restarting the timer can arm it at
> a shorter default resolution and trigger a spurious reset on wake, or leave
> an active watchdog silently non-functional.
> 

