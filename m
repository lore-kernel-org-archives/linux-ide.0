Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772118;
	b=4g+JIB9eG+1DsrjZwCK9+mZ7AZRue76OLvjmzBsyjzG82dNq4158dc64KhjFOARs9t5C
	 hbttv84KRktWxTyYQCSZ5C0nfLICs9PHHfUNGYmchugyFlt62+hBHbDMsLc1K2tKWbLxF
	 /QnMJ1lRGxxfz8ymNyMWN7zIFBqvatpPwmiWths+aYNUmtxBNMEnMtfFP5tedMA59urS0
	 PJWkl/E29O6+yet8lkdgl18+5wv4HKhoVSu9H6BZvAYHg3nrcacqolrnKdN9OOM3ide5c
	 2VqiAG3Lq+EiuTAHWaPIC7MAms6+nCvCzh2afhRTrI+iGQ8phjOIdplHgtQDyh4UFGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772118;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jyZFO6WW0/aJ/eu0Qbhn8X0Kbt3tEA6riRYRiakaGuA=;
	b=Jovczod/m+SIlT5M+zhMO8MF6yAu6V24zRaIQ39lcTBXoMObSvqVcvJh94xdcsWDndsB
	 vkfdscQ050PuZi5Yfu9nuwHDtMp7Vpa519wI2JCSZGxmdCkDpMZs30lmKsAC8M4HS5Obn
	 /M6UQtcGgwQyYdbeYOnNDvv8G2bd4LoG2iay+ipEm30pLVqU+AecYEt9UhemSrN7S3By+
	 LHNKlEm2tc/claYDNPZhalJmA9cXCPtTUkji8MPHVSpHdOXVKq1jF5GX0fMzkuumBEb+M
	 FIUd9bsT0pqA+d+PrxO1gm7WDeh5w6L4c17Rtzb5ITJQ+JSu6PIydbA3H/tLCyyPQCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Le9s18wq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C725C606A31A
	for <linux-ide@vger.kernel.org>; Sun, 20 Dec 2026 13:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Le9s18wq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4174E1F000D9;
	Sun, 20 Dec 2026 13:08:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772118;
	bh=jyZFO6WW0/aJ/eu0Qbhn8X0Kbt3tEA6riRYRiakaGuA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Le9s18wqj/hF9kYZTRYVCQQzDo+DQprcqVD46949NnBUbZe3lbivB4nXn3cHFo2CC
	 NVmtIoC/M71xrwXPG13Gx/SxDvR18EObuVtSdLftEKTTdBfpuo2enc5Wqdvuua0DHN
	 nybr5pQr7Baf65ypFbfOnqJQf/8LFyC8jNbU0tlzrUBulhEkXXtZZ8XY8Mv8DgfdiZ
	 zHu8jp7yVX9mKOtaDtYpFWkcDjuM6REqHq7MGYjLKRIpD7/8e/dKxh0gTP1XAeUZed
	 0KPAYgzWyEiuHsXPDEw8sDmBNAvlfhOvXVpOq3CwsgnRuGkjyqbxkSuyLnGBI0XKkr
	 7bmi4a+rdib1A==
Message-ID: <sashiko-outbox-280362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] ata: libata-scsi: avoid stalls when switching
 between PMP links
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Dreschner" <kernel-2026@dreschner.net>
Cc: linux-ide@vger.kernel.org, dlemoal@kernel.org, cassel@kernel.org
In-Reply-To: <20261220124831.736359-1-kernel-2026@dreschner.net>
References: <20261220124831.736359-1-kernel-2026@dreschner.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:08:37 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ata: ata_scsi_run_deferred_links() kicks sibling queues
  during EH
- [Medium] ata: libata-scsi: wake storm in ata_scsi_run_deferred_links()
  under ap->lock
- [Medium] ata: missing queue ref in ata_scsi_run_deferred_links() races
  with removal
--

commit 4bd27a9f22441c31cbe696c2be7b134801d985fe
Author: David Dreschner <kernel-2026@dreschner.net>

ata: libata-scsi: avoid stalls when switching between PMP links

This commit records port-level command deferral in ATA_PFLAG_PORT_DEFERRED,
returns SCSI_MLQUEUE_DEVICE_BUSY instead of SCSI_MLQUEUE_HOST_BUSY for
ATA_DEFER_PORT, and reruns sibling PMP link request queues when the port
becomes idle.

> diff --git a/drivers/ata/libata-scsi.c b/drivers/ata/libata-scsi.c
> index cd3d9731dd4fe..e14ebf6a31ee0 100644
> --- a/drivers/ata/libata-scsi.c
> +++ b/drivers/ata/libata-scsi.c
> @@ -1831,6 +1831,37 @@ enum scsi_timeout_action ata_scsi_requeue_deferred=
_qc(struct ata_port *ap,

[ ... ]

> +static void ata_scsi_run_deferred_links(struct ata_link *link)
> +{
> +	struct ata_port *ap =3D link->ap;
> +	struct scsi_device *sdev;
> +	int i, pmp;
> +
> +	if (likely(!(ap->pflags & ATA_PFLAG_PORT_DEFERRED)) ||
> +	    ap->nr_active_links)
> +		return;
> +
> +	ap->pflags &=3D ~ATA_PFLAG_PORT_DEFERRED;
> +
> +	for (i =3D 1; i < ap->nr_pmp_links; i++) {
> +		pmp =3D (link->pmp + i) % ap->nr_pmp_links;
> +		sdev =3D ap->pmp_link[pmp].device[0].sdev;
> +		if (sdev)
> +			blk_mq_run_hw_queues(sdev->request_queue, true);
> +	}
> +}

[Severity: Medium]
Can calling blk_mq_run_hw_queues() here without pinning q->q_usage_counter
race with SCSI device removal and cause a use-after-free of hctx?

__scsi_remove_device() calls blk_mq_destroy_queue() before
ata_scsi_sdev_destroy() acquires ap->lock to clear dev->sdev.  Because
blk_mq_destroy_queue() only waits on q->q_usage_counter and never sets
BLK_MQ_S_STOPPED, hctx->run_work can be re-armed after
blk_mq_cancel_work_sync() has returned:

CPU0                                CPU1
ata_scsi_run_deferred_links()       __scsi_remove_device(sdev1)
  blk_mq_run_hw_queues(q1, true)      sdev_state =3D SDEV_DEL
    blk_mq_hw_queue_need_run(hctx1)   blk_mq_destroy_queue(q1)
    -> true (request still queued)      (pending req fails in SDEV_DEL,
                                         q_usage_counter hits 0)
                                        blk_mq_cancel_work_sync(q1)
                                        blk_mq_exit_queue(q1)
                                      ata_scsi_sdev_destroy(sdev1)
                                        spin_lock(ap->lock) (blocks)
    blk_mq_delay_run_hw_queue(hctx1, 0)
      kblockd_mod_delayed_work_on(...)
  spin_unlock(ap->lock)
                                        dev->sdev =3D NULL
                                      put_device(&sdev1->sdev_gendev)
                                        blk_put_queue(q1)
                                          kfree(hctx1)
  kblockd: blk_mq_run_work_fn(hctx1)  <-- use-after-free

For comparison, scsi_end_request() pins q->q_usage_counter with
percpu_ref_tryget_live() around scsi_run_queue_async() to prevent
blk_mq_destroy_queue() from tearing down the queue concurrently.

[Severity: Medium]
Won't looping over every other PMP link under ap->lock cause a wake storm
and long IRQ-off hold times on port multipliers with more than two drives?

On single-IRQ AHCI, sata_mv, and sata_sil24, ap->lock is the host-wide
lock shared across all SATA ports.  Inside that IRQ-disabled critical
section, blk_mq_run_hw_queue() takes hctx->queue->queue_lock on every idle
PMP link and schedules kblockd work on every busy one.

In addition, sata_pmp_qc_defer_cmd_switch() reserves ap->excl_link for one
waiting link, and __ata_qc_complete() only clears it when that link
completes.  Waking all other busy links sends the ineligible kblockd
workers straight into ap->lock contention, command translation, and
another ATA_DEFER_PORT rejection, which re-sets ATA_PFLAG_PORT_DEFERRED
and repeats the broadcast on the next switch.  Checking ap->excl_link
first, or tracking deferred links in a bitmask, would avoid waking idle
and ineligible links.

>  static void ata_scsi_schedule_deferred_qc(struct ata_link *link)
>  {
>  	struct ata_queued_cmd *qc =3D link->deferred_qc;
> @@ -1838,6 +1869,8 @@ static void ata_scsi_schedule_deferred_qc(struct at=
a_link *link)
> =20
>  	lockdep_assert_held(ap->lock);
> =20
> +	ata_scsi_run_deferred_links(link);
> +
>  	/*
>  	 * If we have a deferred qc, then qc_defer() is defined and we can use
>  	 * this callback to determine if this qc is good to go, unless EH has

[Severity: Medium]
Should ata_scsi_run_deferred_links() be skipped when
ata_port_eh_scheduled(ap) is true?

It is called before the ata_port_eh_scheduled(ap) check below.  When EH is
pending or in progress (for example via ata_eh_finish() ->
__ata_eh_qc_complete() -> ata_scsi_qc_complete()), ap->nr_active_links
drops to zero and ata_scsi_run_deferred_links() clears
ATA_PFLAG_PORT_DEFERRED and kicks all sibling PMP queues, causing spurious
dispatches and requeue churn while EH is active.

More broadly, reaching directly into sibling sdev->request_queue pointers
and calling blk_mq_run_hw_queues() under ap->lock bypasses SCSI midlayer
coordination (shost->host_lock, blk_get_queue(), and SDEV_DEL or
SHOST_RECOVERY checks as in scsi_starved_list_run()).  Exposing a SCSI
midlayer helper to restart deferred sibling queues would avoid breaking
that layering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220124831.7363=
59-1-kernel-2026@dreschner.net?part=3D1
