Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797860020;
	b=KcnmRbhAeY1kAffzy1gTrqdU+xB18RiAAqwVfqgdgj9/xAYucibDFJ6pBxVXxnheCdXJ
	 BsictbeA8AXijc0eRjDpHUTcySvRTdWto+Va0ZPhA+M+CZ/qF/U4HmCOMOd+IBKhYlXr+
	 kq8c6vyruuigLxguy2BfXDIcoeqs4nLBetKI10LuDtiTQ1SQ4tbyn9LnY+c1kMYuYT7FX
	 GJX6UfGDnbEXrvx+fEY53s64W+H/BDhY5chMQnUEYoj0+kzgSdoQnhIdbNWawRoiqDLzv
	 GzCWEeGVLvoI03MDNAQToSpSllfBJpeLWcgUsDhnF4/7RAfYR+hJQkFXJGTtK8UrW8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
	b=k+TYxtxRinG3nL5AcZ81kmKtLn8nrXhJz3Pipx/XVjULklC+1xR0vEVr/TwxjKCX+xe2
	 6k5s2v5UlGfw/XdX9jpUIK+ZKL3hcDrH/UBEQWIrVfMQjPBFkZtQcDkljZBlXvGHaIkts
	 7MRNLBP5T0Vj32FqEbOAPFntBuwiebsYTKMeDxLg6Jwi6ETRxBpYHntLRJ0MNTAJlnc0S
	 iqTYQc8uaQneglSx5oI0UYRT6KmvtJBSxNB/QXWkfAr0kJujWZKqLGN5GEf2pMITqmJzV
	 Y2tqBO98UwlBICMaHBzDMgbMKzfJ/XRQ0IdKktwbb2TiMdDA44yM0neU6MiFt+S+Eqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pl3NzJww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824EC606A33A
	for <linux-watchdog@vger.kernel.org>; Mon, 21 Dec 2026 13:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 824EC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pl3NzJww
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so25617025e9.3
        for <linux-watchdog@vger.kernel.org>; Mon, 21 Dec 2026 05:33:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797860019; cv=none;
        d=google.com; s=arc-20260327;
        b=O+EOOehsbwcuG2cz3zjm49rD89nXAA5SF65hc+s5/N3mtp41oenaqNl8LoqrA1FG7H
         VK5WCn0ZgR4YyIMmyi7TWltwDesrIZjEJvBt5UJ7SCbYZVZ1da5zOWxQzxqWXCWoM6NR
         NZfvjnAJCjarSOeWjZcOcaL5r+7eASLO0CMiW6BvexWoi6AQuF1Ts6vKUZf3XIGKojB9
         KNqN6yJ6tNM6xe2u+ML+VrTEGl4xcU7oqkY5rocyKRfC7OvHHAKHbKcl5FsOebsYfSfN
         VO5v46qyvrpSfkOJ0iznp3UIaSzPJs8iCDwiiGUaaAYniBUeuFndQiGRIvUmtV76bLQJ
         nybA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
        fh=tw0J9f5hdzVlJrx6pwH3dbe425vF5k0GraCc+vgTvdE=;
        b=e3BOSHfPgYAMLiLPdI8JI1OXHnppuxi5q0oSiUb0wafxhQCOPlDtHw+r7qspj9/fuN
         KSu4jLxe7+bWNE+RAKWcAZK6tttQz69QBiRHKiZ5idgoB6bQw4fcldoeJr0KWZVQpEPE
         ek/CiescFOeWE54jjoWL7xy54iIHs82IyFe6uyX+fiBPqiVzn/CgCL0huDg/TfuIP/sr
         fijhl4spqOHKoiS4U62JYk6RKN43807iEEgufyaiGT8Cx66uQ0Hvem6xoYYyrMwGvzdL
         d1Bf2ObWx+fFOR+i1bJ6wGyH1EoTHIEwBcWY/8yHfu+lb6X31P96AIutQ45mRGK8LUP7
         jUug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860019; x=1798464819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
        b=pl3NzJwwKD6RuFPvqni8oVr3vSu6De67ws5HkkTqsnMQl+10bNEdfDitrGut8TG9Dk
         hjpSpquGNAmZZXexajFe7p0dIKwsrqtsOVNRR5cvTWGd4hrBO0nIkzZ7ZfrpIi/nIJVN
         RkcVutcFHQQdLcPcLn9M3Awwb4p66KmJwHH5n1hMRv7TQ2EzI5kWESmPAfQM0NpGvufo
         +Fs75sbABSlcBShEq5n/EDk9gNRpDHAp3lst5uRjFysQsyHEMNyTIADjtTlvfF+at/aA
         wY7GMgcsJQMmxdSl8DpiXq2VVrs/jG/CuMqZfErrtLDrZCaf+OjBLEyuEBHqGSG+J4ED
         NoLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860019; x=1798464819;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
        b=x0AUBRI0Sbwr1UuuRXvl/eYs+Ddzlp6jWMYEsG4rMzYRT+hdBAzOo4quNOQ+ycpFPJ
         JFqKKHQ/G+9eOGyyj1rwEMs22I3QZql6SOVQ2/dcaiYZXt7k0wIhqymKucx09QXYTGDW
         NAkBzJrKbqutYqJRAYYowGbk4x5P3yBBEOzSANVLkXnGbYzvg+gZk6aI5NP1AbrA4Lnq
         SW2T2c0CUdbnY41Fc+/uwSuk+lv/zdIWMkgF8bcdzZIjjP2qVqNxHwhOWtUy6JKEOA+f
         uXXBzWppKboDO+Yi6ldab/3CaiiOc1rc2+WQAvlbfKIuijHxNbfDnPj7PvRueYru1Exm
         JndQ==
X-Forwarded-Encrypted: i=1; AL+hErGgkRl7rLvMW7NRsGN6/n7YVoMo4ZxLX6BUtllF+JXHbhRzFHmoMB3cTYc6X6U6jP6O4xE9yOeUyPJSICZWBQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFj8ogetmzKWXyzfZh+vRhIeGYCZp68f16O4iwZX3bw3aFlJRtU
	7Dp61IL/Or9M/gtKKVYkeESb0PjGVIc94UzWbj4l543DZ+r06FVzkD9NxtG2FR76P3poDqnaFfj
	kEA4Ml8iMrhlI5LMY/j2hb36A/CCKV6g=
X-Gm-Gg: AZFdTZfUbiqELLGlBSBN0s/gJAi/rAFW5MheAatA6gMMpltXbBOLGpVhTEOnEkAIjCH
	H/RiDtS6y+je3n3KtsKMrhgadbodDjGjwrvEdXSQCkm5zYx2j1ZO7IvwvWhLBW2HYPsPWi+utX1
	nrzRX0QAdzpfP7yYr+7dUn3/KfeFrUFRzPvBgTs6pSrtbEn4gzungSVkX3OoJgW1iIvMoYtT+qD
	IsAfQVeVFIutJzy/3jBE2eudVgC4cCj5CM5C2tRpMJrfApGPxECDhIfkvMPL7ZO89cPB6dFanpU
	Dzc50AThIkJtgRKX63v/xT02iUwvcgh2+AQPfov5NkLzknPV3qOHXTyInpiNYXupyYtku6vXjl3
	0U3iFCMChetBdm0vi+kkyYHR6oGR8Dte0RmoqPUp6d3w1XNNv6Snqm5n/tpIGdjo9V4fbSmzrp1
	Pg0Ef49jmGyFdLe2lYVWgXKfmM/ja8rBVbw2vKfdf3iYacET32reSV32ht6+lwJtYiLaPEr5AlC
	BdnkmOLJG7ifeUT1BAj53QwNz4i/gGjmWfCJBhSbt/lzNAmxUK+UYO9ENrqFQ==
X-Received: by 2002:a05:600c:4f84:b0:4bd:c354:3892 with SMTP id
 5b1f17b1804b1-4bdc3543c3amr44811005e9.2.1797860018735; Mon, 21 Dec 2026
 05:33:38 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111110700.3331225-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <CA+V-a8t1ikHenwg4WKdfpr2qFnAmFQzzgawz7BbzqeoYDqMY_w@mail.gmail.com> <fd278aa7-ee1b-441f-b254-2581930e1f03@app.fastmail.com>
In-Reply-To: <fd278aa7-ee1b-441f-b254-2581930e1f03@app.fastmail.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 21 Dec 2026 13:33:10 +0000
X-Gm-Features: Aa3M54rLZokdUY4LlKYrdlieiTkspIei_wCetymKoXtSbxNx_UhQMXaXELQsplM
Message-ID: <CA+V-a8vFhpyhpGf=Y7TVSau5_9c580d-5D3TBshpmetscmWvOA@mail.gmail.com>
Subject: Re: [PATCH v9 0/4] watchdog: rzv2h_wdt: Access WDTDCR through
 CPG/MSSR syscon
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Guenter Roeck <linux@roeck-us.net>, Magnus Damm <magnus.damm@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Wim Van Sebroeck <wim@linux-watchdog.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Fri, Dec 18, 2026 at 3:30=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Prabhakar,
>
> On Wed, Nov 11, 2026 at 11:07=E2=80=AFAM Prabhakar <prabhakar.csengg@gmai=
l.com> wrote:
> > On RZ/T2H and RZ/N2H, the watchdog debug control registers (WDTDCR) are
> > located in the CPG/MSSR SYS block rather than the watchdog register spa=
ce.
> > This series exposes those registers through the CPG/MSSR syscon and upd=
ates
> > the watchdog driver and device trees to use that interface.
>
> That part LGTM.
>
> > Normal start and stop operations use the syscon regmap. Since the watch=
dog
> > restart handler runs in atomic context, the series also adds a lockless=
 CPG
> > helper for restarting the counter. Existing device trees using the sepa=
rate
> > WDTDCR register region remain supported.
>
> Probably it is unsurprising that I am not that thrilled about the
> helper.  Are you sure you need it? According to the comment at [1],
> you can set up your regmap for atomic use (flat or no cache and MMIO
> regmap)?
>
The SYSC regmap is already set up for atomic use (fast_io, no cache,
MMIO), so sleeping isn't the issue. The issue is panic restart:
smp_send_stop() can halt another CPU while it holds the regmap lock in
rzv2h_wdt_start()/rzv2h_wdt_stop(), and the restart handler would then
spin on that lock forever, whatever the lock type. The helper avoids
taking the lock for that single write; normal start and stop still go
through regmap.

A possible panic-restart deadlock looks like this:
1. CPU1 is starting or stopping the watchdog. rzv2h_wdt_start() or
rzv2h_wdt_stop() calls rzt2h_wdt_wdtdcr_count_start() or
_count_stop(). That calls regmap_clear_bits() or regmap_set_bits(),
which acquires the SYSC regmap lock for its read-modify-write.
2. CPU0 panics and begins restarting. On the arm64 machine_restart()
path, it disables interrupts and calls smp_send_stop().
3. CPU1 is stopped while holding the lock. Its execution halts before
it can release the regmap lock.
4. CPU0 runs the watchdog restart handler. If the handler accesses
WDTDCR through regmap, it tries to acquire that same lock and waits
forever. Changing the lock to a raw spinlock does not help: CPU1 still
cannot release it.

regmap_read_poll_timeout_atomic() has the same problem: it calls
regmap_read(), so it can hang on the first read before the polling
timeout is checked. The lockless CPG helper avoids the deadlock by
doing the WDTDCR read and write through direct MMIO callbacks, without
acquiring the regmap lock.

Please correct me if I am misunderstanding.

Cheers,
Prabhakar

> [1] https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/regmap=
.h#L157
>
> Gr{oetje,eeting}s,
>
>                                                 Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds
