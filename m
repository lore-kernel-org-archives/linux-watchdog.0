Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862096;
	b=VSdzzBaHwMBk1hFc4ub7QEX+ieEW3pQK0oN6qau3WKGETeKVnTg48K1pfMpO7uZiBncH
	 lYGtWE8yJOJqU+K8p9ks/SwQbLIv67WT5HXzqINhnmQXK4Zz3qTPsQaOFtACqK2x9y6DY
	 jF0o1sDQsyrMPeDEUBBuDZplVdLvwGQqWSVFrxL2GSgjm6pPHIbtOlssFOKNn0gLfGP1H
	 7gK7m17CYOB5P13ElO9jdUSDeSqjls8OVmFs4aWkSVbSEJbgN8s/xRRNFC0b97ll58qnt
	 UGVPAPqyKyJXHqcb2fmnOmc9sNiJiRKkl+w+i7Nq2oz+s1rYlzz0K0MPU74uY2gsbwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862096;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=ZyycwSUS95ocMdIvdjqa4VsAnmZy0Np/SyYx8809ZRQ=;
	b=fEQo96H4KLxaAp8pA07/WU6Tf6NBD40vuldtW9FgfMSDllBc0pwNumuajDpPc4FaMifB
	 hXIR2dDZw1AnpbUpFNI0O+v0p5D4WZyxsCKIuXYW/JugWS/G5KzhG9A6fh64rPMd6NhqX
	 GWCeF+37uM0VoEECB+X0t0Q+4gMriNj3CsW+53+K8NVhIIuaTJVwSrcAoLamzkhE4OhY6
	 zZKNVOjs6vZEvRaMM1OzhvavAISnXotMpoXWnOQKiz6YFRlPTSVfOKAPxZdW7PZH6dzbr
	 wYpNvMJUtVfrZfTY8YSGsA8wkkuJM0RZz+WEhlKbOfO2IetcBApMHNhmwnbAwa5/HkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=s02Pfc9Z;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lxjNWiLi;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=s02Pfc9Z;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lxjNWiLi;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E495606A31A;
	Mon, 21 Dec 2026 14:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E495606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=s02Pfc9Z;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lxjNWiLi;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=s02Pfc9Z;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lxjNWiLi
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 971B71FB21;
	Mon, 21 Dec 2026 14:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797862093; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZyycwSUS95ocMdIvdjqa4VsAnmZy0Np/SyYx8809ZRQ=;
	b=s02Pfc9ZWZiUxaWvYPdERd3a6k14DES+ZpDOO4T66CZXC+NrLpwSUKn75Bs1tEUNazxjam
	itbX+AO1KV8a47WnLQRBxhUqXULyZaDUQ5qUjNZeBAph8IOvcVVaTAPenNpwjC+i9rsN8C
	hqqpCMcBRsT/BVBvMIl5fduvc/6ICR0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797862093;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZyycwSUS95ocMdIvdjqa4VsAnmZy0Np/SyYx8809ZRQ=;
	b=lxjNWiLin/vf+1EpulKRkKlOFdTl07PmPxgxsjUHFuu4JO5tTUeHsoUh0DXMvKjOmcLge7
	WtUz7jex5n8+SUBQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=s02Pfc9Z;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=lxjNWiLi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797862093; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZyycwSUS95ocMdIvdjqa4VsAnmZy0Np/SyYx8809ZRQ=;
	b=s02Pfc9ZWZiUxaWvYPdERd3a6k14DES+ZpDOO4T66CZXC+NrLpwSUKn75Bs1tEUNazxjam
	itbX+AO1KV8a47WnLQRBxhUqXULyZaDUQ5qUjNZeBAph8IOvcVVaTAPenNpwjC+i9rsN8C
	hqqpCMcBRsT/BVBvMIl5fduvc/6ICR0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797862093;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZyycwSUS95ocMdIvdjqa4VsAnmZy0Np/SyYx8809ZRQ=;
	b=lxjNWiLin/vf+1EpulKRkKlOFdTl07PmPxgxsjUHFuu4JO5tTUeHsoUh0DXMvKjOmcLge7
	WtUz7jex5n8+SUBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5F7ED1339F;
	Mon, 21 Dec 2026 14:08:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id GLG7Ec0yKWthfwAAD6G6ig
	(envelope-from <mmoese@suse.de>); Mon, 21 Dec 2026 14:08:13 +0000
Message-ID: <c697f02e-3125-4fb6-a270-9308e4feda1f@suse.de>
Date: Mon, 21 Dec 2026 15:08:12 +0100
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
Subject: Re: [PATCH] watchdog: menz069_wdt: release mem region if registration
 fails
To: Luyao Bai <bailuyao1997@gmail.com>, Johannes Thumshirn <jth@kernel.org>,
 Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261220185415.3912469-1-bailuyao1997@gmail.com>
Content-Language: en-US
From: Michael Moese <mmoese@suse.de>
In-Reply-To: <20261220185415.3912469-1-bailuyao1997@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spamd-Result: default: False [-14.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com,kernel.org,linux-watchdog.org,roeck-us.net];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCPT_COUNT_FIVE(0.00)[6];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim,suse.de:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -14.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 971B71FB21
X-Spam-Flag: NO

On 12/20/26 7:54 PM, Luyao Bai wrote:

> I have no MEN hardware. I tested in a QEMU guest on
> v7.4-rc7-58-gdb76e4b3b62c with a test module that registers an MCB bus
> without hardware behind it and adds a 16z069 device, so that the
> unmodified men_z069_probe() runs through the bus core, with the N-th
> allocation made to fail (fail-nth), for N = 1..74. Without this patch,
> watchdog_register_device() failed in 43 runs; after each of them the
> region was still requested (/proc/iomem: "200000000-200000fff :
> z069-wdt") and probing the same device again without a fault returned
> -EBUSY. With this patch it failed in 41 runs, the region was released
> each time, and none of the following probes returned -EBUSY. Not tested
> on real hardware.
I don't have access to hardware either, and I'm not sure anyone here 
has. It's simple enough that this should be fine still

> -	return watchdog_register_device(&drv->wdt);
> +	ret = watchdog_register_device(&drv->wdt);
> +	if (ret) {
> +		mcb_release_mem(mem);
> +		return ret;
> +	}
> +
> +	return 0;


Could be shortened though, to:
ret = watchdog_register_device(&drv->wdt);
if (ret)
	mcb_release_mem(mem);

return ret;

Anyway, looks good to me

Reviewed-by: Michael Moese <mmoese@suse.de>
