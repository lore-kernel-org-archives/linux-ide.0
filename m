Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822393;
	b=Tc7yKGi8xpUHDy9egRB2xa0G+cRqRcwBobLpnKx7JrRYmT3hVmMPKCMsWX49dvXMn54d
	 +693kzaj6sPBPZYPVqdhvvhw96PyuTWWHSgWYPgUFOI5yK2aXk8rl/6bUNUAh65eblk71
	 KMgzYw4W9XGhrnd6u3aYqBeM9dsfdMPuchohsvYGr8p7IR3Za7jO1JAA6g2K/Ggl8qZtX
	 We5hp5KGNFtpYMxKwWzWPxlEkz1CwRTYI9qO4K3/l6a7Q0A8QNbuWoouVIuSv90/O4Eks
	 Wu2SjQHkP+msY58GQspqUf9VFViFnP5py1JSErfGOuQ1/e7GOlW8nHyk8dN26w8hTtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822393;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=SDd8Wfu7RcHWqCQkzGvG35zW5znzIJLFuZIV9xmP20k=;
	b=cEwJoL2Tia8md6QWJM+HlO7a3r78NfUbjn8DPR9XqdWA7xRxhTmQB/Iu2CeNKdPN8a5B
	 Ob4Q9t73U/bvs4JLGmKpJGxk90d77KNMHJkzrSacFpaOxE/bY5u0KcAXr7tjdw3S1sB7b
	 0sYNT8BroMfFk/Cv4YCzzYKndwUUxIb68ifd501lTcXrKMZ+rxNk+oKbYsRP3ydU/S9fN
	 5pK5KZ3hs1bmvGx826M7HwAQqVc5TwWwJJDN+ZbcgDMwgBcovq/cWSER1ogfdiDTUGY9Q
	 NCymWt1jyBx13R1D/gHUj1BhjCU7aJW8QkL4yC/iNm8wNVWUq4DsL8TpMvu6hdJvdsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E5D606A335
	for <linux-ide@vger.kernel.org>; Wed,  9 Dec 2026 13:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E5D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7d2d1b4a83aso187039137.3
        for <linux-ide@vger.kernel.org>; Wed, 09 Dec 2026 05:19:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822392; x=1797427192;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SDd8Wfu7RcHWqCQkzGvG35zW5znzIJLFuZIV9xmP20k=;
        b=cHysJfA44APb4llDLF+uZu1Ui4K/okJJyKc9ZpJrmGee1J6tXJDpV/XLmayYwTLiyj
         OdRDkiFzZrsR0koFbBYJhXdczRLz250/viO8YPjq2xjOOsx3VSZWRWuuAiYGlxWOUhaV
         WyqWFNPIEt0r3kv6OKroOH/Cnxe6px2z7fR64EehpPyXmAsq2RfNKuSU8MDctI92wUQ+
         Fec+peGA7eArNeak9DLOPOL/qwHEvJQDEMBXwrT69YX+YP0o8Ymjvq6n6h5LdXI359Kv
         0ezgVlIHTL2yOLPSaRAZx4jc1f1adz3bqr4NHxFR1NIxr9+dNYVHoGCuJeSgj/gQQp6/
         BR5w==
X-Forwarded-Encrypted: i=1; AL+hErHz6Np+r6cSyVRjqlScrl4tTWGpwbTa6HVyUBlkLBAMDs8Xk4LZtkWSlQ5AgephgKl1KA/hujfvUtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyim658ZkcAoaAjuKWSDn/3vA5rvgRi6Ysrz3NRHc4qRY/AkPt
	/QdwqliAyHeDjUtZqzRinzHAJ0l1Y8Jfn5k/38knEagMSMgeQuTBnL+KVY7dhQKs
X-Gm-Gg: AZFdTZdD3mh1xOtPplZE+yY4LnWOgQyc9k8FcgLXgtPiFU/v1Mnp1qCKxZ7svqDG5aA
	9vNBdVOT3k1WmB/sxZKeH4p8Y4isgWgF3xrIzc7Wu9OYHQJuBZYY1HVL39hVNtywiiyJu+K+3Iv
	4/nhqw+L0P7OcCCQYGLWHxDGf3zP3z9lxvTyH3XGcStwvaTWFbzNA0BoDfadSA6yBIUE9n6uYJT
	tNDOPbtzHppcYtJeB3IZBmo9kMflMrRQGoVPzUyj/0D5N2o6/c7ko5ECWfPUmGw8R+uHpjqGg7Q
	IDKGfILN2TF7GonsmmBKYFtiwwYq0aQBGcdVEGEab144XPpMnMItg5/ELqK8oH4BdWMBYy4d6l3
	F0OfGkRW4aaLFk5nqr4CjBmgQOv/Caf8UYkexTI4YaEZ04FwHoATXnLbfHwPnVSBeAQepS8K5qv
	Ep8NoAH86Bs+DG0XJBmdYoZ1kGKi1kne7xhzRQdykxqfT/2vXL+K8twdJQ86mVzrjhge94MylKI
	4SXNjmfIedXL0cAobFjwyxl15uRHdpM/zscX2a2Ucpu0ZCF4BayV8a2fjhyHmy59NzXTYUNYmdW
	N3wTc7yWMhTAox1eT0N9qNET6u/RV0GihU1FxIFVhhOt9ArgGoEKxJSxbwlgcv4SSMYtHL27Nip
	HdvtSRBbpKGE=
X-Received: by 2002:a05:6102:1621:b0:7d2:7dcd:7c99 with SMTP id ada2fe7eead31-7db48f3ffb5mr830834137.7.1796822391955;
        Wed, 09 Dec 2026 05:19:51 -0800 (PST)
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com. [209.85.217.42])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db481730a1sm944922137.2.2026.12.09.05.19.51
        for <linux-ide@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:19:51 -0800 (PST)
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7dad1e3e649so230576137.1
        for <linux-ide@vger.kernel.org>; Wed, 09 Dec 2026 05:19:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGRxTV1o/34/I9ydZ7Fz+G0t+u8gr6WcfKl774yK3+FBUDhc1IVHQ9N4sr9S1XR8o/DcxQVgjXALIw=@vger.kernel.org
X-Received: by 2002:a05:6102:5106:b0:7d0:3ed0:c61d with SMTP id
 ada2fe7eead31-7db48adecd4mr864926137.2.1796822391235; Wed, 09 Dec 2026
 05:19:51 -0800 (PST)
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205063914.2524991-1-praneethb2002@gmail.com>
In-Reply-To: <20261205063914.2524991-1-praneethb2002@gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 9 Dec 2026 14:19:39 +0100
X-Gmail-Original-Message-ID: <CAMuHMdW+fjozYc6kNogmjNDd2AKJu8zaKQ30iEAjc3Rm=ra45Q@mail.gmail.com>
X-Gm-Features: Aa3M54rPDfDUKi4Ypdeqdv1cxwaoHJ3ZOx9v0RXDNyq7HxkzzbFvABhtUOMjVeE
Message-ID: <CAMuHMdW+fjozYc6kNogmjNDd2AKJu8zaKQ30iEAjc3Rm=ra45Q@mail.gmail.com>
Subject: Re: [PATCH] ata: pata_parport: fix FIFO drain to read 4 bytes at a time
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, stable@vger.kernel.org, 
	linux-ide@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Praneeth,

On Sat, 5 Dec 2026 at 07:39, Praneeth Balasubramanian
<praneethb2002@gmail.com> wrote:
> pata_parport_drain_fifo() flushes incoming data on the error recovery
> path by calling the protocol driver's read_block() with count = 2. The
> kbic driver requires count to be a multiple of 4. Modes 1 and 5 of
> kbic_read_block() loop count / 4 times. With count = 2 the loops do
> nothing and no data moves. DRQ never clears and the drain loop runs to
> its 64K limit. It reports 65536 bytes drained even though nothing was
> read.
>
> frpw.c and epat.c are worse. Their mode 5 handlers write to
> buf[count - 4]. With count = 2 that is two bytes before the two-byte
> junk buffer on the stack. Each drain call underwrites the stack below
> that buffer.
>
> Read 4 bytes per iteration into a u32 and advance count by 4. All
> protocol drivers treat count as a byte count. The value 4 is a valid
> multiple for the byte, 16-bit and 32-bit transfer modes. The drain now
> moves data in every mode and the reported byte count matches what was
> read. In frpw.c and epat.c the write lands inside the 4-byte buffer.
>
> This was found by an LLM-based audit that checks code against the rules
> stated in kernel comments.
>
> Fixes: 246a1c4c6b7f ("ata: pata_parport: add driver (PARIDE replacement)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>

Thanks for your patch, which is now commit d931ef03ae50ff7f
("ata: pata_parport: fix FIFO drain to read 4 bytes at a time")
in libata/for-next.

> --- a/drivers/ata/pata_parport/pata_parport.c
> +++ b/drivers/ata/pata_parport/pata_parport.c
> @@ -300,7 +300,7 @@ static void pata_parport_drain_fifo(struct ata_queued_cmd *qc)
>         int count;
>         struct ata_port *ap;
>         struct pi_adapter *pi;
> -       char junk[2];
> +       u32 junk;

Yeah, kbic_read_block() may access buf using 32-bit accesses,
requiring 32-bit alignment.

>
>         /* We only need to flush incoming data when a command was running */
>         if (qc == NULL || qc->dma_dir == DMA_TO_DEVICE)
> @@ -308,10 +308,14 @@ static void pata_parport_drain_fifo(struct ata_queued_cmd *qc)
>
>         ap = qc->ap;
>         pi = ap->host->private_data;
> -       /* Drain up to 64K of data before we give up this recovery method */
> +       /*
> +        * Drain up to 64K of data before we give up this recovery method.
> +        * Read 4 bytes at a time: some protocol drivers (kbic) require
> +        * count to be a multiple of 4.
> +        */
>         for (count = 0; (pata_parport_check_status(ap) & ATA_DRQ)
> -                                               && count < 65536; count += 2) {
> -               pi->proto->read_block(pi, junk, 2);
> +                                               && count < 65536; count += 4) {

+= sizeof(junk)

> +               pi->proto->read_block(pi, (char *)&junk, 4);

sizeof(junk)

>         }
>
>         if (count)

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
