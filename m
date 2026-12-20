Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.195.37.255
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787553;
	b=18efuszWHUQXUqyOFzb79J+1kRwQDGhkdhnj0hAMrT4pUM+p2KsdXzhYBZWpmvl7NTvn
	 fom+8uSZXFS8u4SEFIsMyltbSwT7EoEItnuJo4CwSFRq1gZ/0ckT4K9+mYcJF9cfWoSat
	 5kzJiuPkFsscWqONgfeFlKFKyW0SYUyLghfn5/tCnD670c1OaIfx+wV9Libk5M2eQMwQu
	 fRKn9B17D19cC/3TjtmMfOtXzcAbHMBcL+gpWZDYy1IriF8qYgKYphBM59+HApUPnp3UB
	 YDGAY6aCHR+5hSXWJF/r2RMxQelq3gUJHmY3meM19y9Mn6+B5Nw2RmX9TNr/WKSiJrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787553;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=sw3AQ4uFUdPPKWJ01DductFJ9rKrI7K+uSWBaLe+VyI=;
	b=dP9Hyd/HCP7krYQ2Zb/Yt23x4MppprmgyPP+5iuwRxTb7G2UrlDhoQ48UmHXKgO8KXln
	 lERBsSNrPQi9G1vOOnG/In0Eg+1oRBEVplXNvEvIx7Gs3FAj/WBf3bXwxRmFMI/GdYURb
	 x5NC0d8ktLrg1r/F3ragTIPSDZWbhdEPrvY85nfoRATPfUQaGFLAZasZipGGBaD9N6OWu
	 xUuZPtzzq+IIZUj/d7hVl3H7Gj9eCalv+jeA8ZgHuVq0IjO7H1a0FU8SwnClpZtWikb4i
	 VgPYpWSZF1ch6aa4xzUn2fkpb+5Bx+xl93zAJXMJkTF3ijTCzo+cYiZ2X3ZvtzuDmxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dreschner.net;
	spf=pass smtp.mailfrom=dreschner.net;
	dkim=pass header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=jR+QzTP5;
	arc=none smtp.remote-ip=159.195.37.255
Received: from server-g12.dreschner.net (server-g12.dreschner.net [159.195.37.255])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF39606A32F
	for <linux-ide@vger.kernel.org>; Sun, 20 Dec 2026 17:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF39606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dreschner.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dreschner.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=jR+QzTP5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dreschner.net;
	s=202602; t=1797787549;
	bh=W7fke1UvO3hN8zRQiIwgIjSMEasWIlapfaFDssjfc6A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=jR+QzTP5UBXJrOnYeE9K5tOQnomVVLB63r79m01mtxaddC9b1xYRYWoHeyYplj4mm
	 s/sqYWIZ2QnwTWhrxnNuWNZD2zp2I58kr2DI1uX0UZoMcuLV7IohSncQFG+ZJ7bb6Y
	 cyjCMuWoCHKDlN9PFohMufGQMa1X8orqu3iKdJVwkGk/uEV6VnUdx8ezDVQ9SohDty
	 faAUM6vEs+zEBblKdU8YD0A2cNkDUZVyx1104Bj+cwB1tAZ9uwZYKcV4GNFo4EAMEy
	 6iDFL5e0IRVT8Rir7ysknunHNEp6XQQxx/IiTH/FnJ4lifS0m1BSYzsz0mMGM8OEWC
	 Klcbb+DaeNaEmqEFFVGW8zPHsv+4VJg+4U2NzGp0W682+UTgIf/R9P558r7o/K9ePq
	 EgieBDw3JIQ/Dg4dcnz338oNUOmMpBcRTX8+tp3oKAilkGdNReFgqY/yZIWsSMZpM6
	 EIHfkxthkpFStxZ4QiBS1ph2UtmECAG2jcZTEVVwYBEDHfPfaGtZCXKCSDjllZrRWT
	 RbQCXN1Rkqo4zOpI+JrFFDYxS8uJTMjdgA3haH8u2Y3bC7A8rng8DueETlsFA8uLk/
	 q0J8fAjFJ3ZfmHKnn4+3Cf/cWmcsaSnidsdFhHmHAAOAqSoJIdAM61PXHzjX2ruBWa
	 pOauH2b9C6AGL39GqBeq+6Jc=
Received: from [192.168.100.143] (p5dc2d0f4.dip0.t-ipconnect.de [93.194.208.244])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by server-g12.dreschner.net (Postfix) with ESMTPSA id B7A935F7F2;
	Sun, 20 Dec 2026 18:25:49 +0100 (CET)
Message-ID: <ce0eb0ef-4c80-4f91-9228-93b90a1483d4@dreschner.net>
Date: Sun, 20 Dec 2026 18:25:40 +0100
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] ata: libata-scsi: avoid stalls when switching between
 PMP links
To: sashiko-reviews@lists.linux.dev,
 David Dreschner <kernel-2026@dreschner.net>
Cc: linux-ide@vger.kernel.org, dlemoal@kernel.org, cassel@kernel.org
References: <20261220124831.736359-1-kernel-2026@dreschner.net>
 <sashiko-outbox-280362@kernel.org>
Content-Language: de-DE, en-US
From: David Dreschner <kernel-2026@dreschner.net>
In-Reply-To: <sashiko-outbox-280362@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Thanks. I have a v2 for these points and will send it once I know
whether the approach is OK.

1. Race with the removal of a device: right. It takes a removal through
    the SCSI layer (echo 1 > /sys/block/sdX/device/delete), because on
    hot unplug libata clears dev->sdev first. v2 holds a q_usage_counter
    reference while it runs the queue. With an artificially widened race
    window, KASAN reported a use-after-free with v1 and nothing with v2.

2. Wake-ups during EH: useless, but harmless, because
    scsi_restart_operations() runs all queues afterwards. v2 skips them.

3. Too many wake-ups: if a link has reserved the port (ap->excl_link),
    v2 wakes only that link. In a VM, v1 and v2 are equally fast with two
    and three devices.

While testing v2, I found a drawback of both versions that I had not
mentioned. A device with one small command at a time now gets one turn
per batch of the other device. Before, it could send many commands while
the other device waited for its retry. In a VM with a simulated port
multiplier, with 4 KiB reads (QD1) on one device and 256 KiB writes
(QD16) on the other:

                         before       v2
   reads per second        1889       83
   longest read           52 ms    21 ms
   writes              142 MB/s 294 MB/s

On my SSDs, with big reads on the other device, the small reads are then
about as slow as if both went to the same SSD: medians of 72 and 66 per
second on two SSDs, 67 and 64 on one (1 MiB reads, QD4).

Damien, Niklas: is that acceptable? And is it OK to run the queues from
libata, or would you prefer a helper in the SCSI layer?

Claude Code (claude-opus-5-5) wrote v2, ran the tests and drafted this
mail.

David

On 12/20/26 14:08, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] ata: ata_scsi_run_deferred_links() kicks sibling queues
>    during EH
> - [Medium] ata: libata-scsi: wake storm in ata_scsi_run_deferred_links()
>    under ap->lock
> - [Medium] ata: missing queue ref in ata_scsi_run_deferred_links() races
>    with removal
> --
> 
> commit 4bd27a9f22441c31cbe696c2be7b134801d985fe
> Author: David Dreschner <kernel-2026@dreschner.net>
> 
> ata: libata-scsi: avoid stalls when switching between PMP links
> 
> This commit records port-level command deferral in ATA_PFLAG_PORT_DEFERRED,
> returns SCSI_MLQUEUE_DEVICE_BUSY instead of SCSI_MLQUEUE_HOST_BUSY for
> ATA_DEFER_PORT, and reruns sibling PMP link request queues when the port
> becomes idle.
> 
>> diff --git a/drivers/ata/libata-scsi.c b/drivers/ata/libata-scsi.c
>> index cd3d9731dd4fe..e14ebf6a31ee0 100644
>> --- a/drivers/ata/libata-scsi.c
>> +++ b/drivers/ata/libata-scsi.c
>> @@ -1831,6 +1831,37 @@ enum scsi_timeout_action ata_scsi_requeue_deferred_qc(struct ata_port *ap,
> 
> [ ... ]
> 
>> +static void ata_scsi_run_deferred_links(struct ata_link *link)
>> +{
>> +	struct ata_port *ap = link->ap;
>> +	struct scsi_device *sdev;
>> +	int i, pmp;
>> +
>> +	if (likely(!(ap->pflags & ATA_PFLAG_PORT_DEFERRED)) ||
>> +	    ap->nr_active_links)
>> +		return;
>> +
>> +	ap->pflags &= ~ATA_PFLAG_PORT_DEFERRED;
>> +
>> +	for (i = 1; i < ap->nr_pmp_links; i++) {
>> +		pmp = (link->pmp + i) % ap->nr_pmp_links;
>> +		sdev = ap->pmp_link[pmp].device[0].sdev;
>> +		if (sdev)
>> +			blk_mq_run_hw_queues(sdev->request_queue, true);
>> +	}
>> +}
> 
> [Severity: Medium]
> Can calling blk_mq_run_hw_queues() here without pinning q->q_usage_counter
> race with SCSI device removal and cause a use-after-free of hctx?
> 
> __scsi_remove_device() calls blk_mq_destroy_queue() before
> ata_scsi_sdev_destroy() acquires ap->lock to clear dev->sdev.  Because
> blk_mq_destroy_queue() only waits on q->q_usage_counter and never sets
> BLK_MQ_S_STOPPED, hctx->run_work can be re-armed after
> blk_mq_cancel_work_sync() has returned:
> 
> CPU0                                CPU1
> ata_scsi_run_deferred_links()       __scsi_remove_device(sdev1)
>    blk_mq_run_hw_queues(q1, true)      sdev_state = SDEV_DEL
>      blk_mq_hw_queue_need_run(hctx1)   blk_mq_destroy_queue(q1)
>      -> true (request still queued)      (pending req fails in SDEV_DEL,
>                                           q_usage_counter hits 0)
>                                          blk_mq_cancel_work_sync(q1)
>                                          blk_mq_exit_queue(q1)
>                                        ata_scsi_sdev_destroy(sdev1)
>                                          spin_lock(ap->lock) (blocks)
>      blk_mq_delay_run_hw_queue(hctx1, 0)
>        kblockd_mod_delayed_work_on(...)
>    spin_unlock(ap->lock)
>                                          dev->sdev = NULL
>                                        put_device(&sdev1->sdev_gendev)
>                                          blk_put_queue(q1)
>                                            kfree(hctx1)
>    kblockd: blk_mq_run_work_fn(hctx1)  <-- use-after-free
> 
> For comparison, scsi_end_request() pins q->q_usage_counter with
> percpu_ref_tryget_live() around scsi_run_queue_async() to prevent
> blk_mq_destroy_queue() from tearing down the queue concurrently.
> 
> [Severity: Medium]
> Won't looping over every other PMP link under ap->lock cause a wake storm
> and long IRQ-off hold times on port multipliers with more than two drives?
> 
> On single-IRQ AHCI, sata_mv, and sata_sil24, ap->lock is the host-wide
> lock shared across all SATA ports.  Inside that IRQ-disabled critical
> section, blk_mq_run_hw_queue() takes hctx->queue->queue_lock on every idle
> PMP link and schedules kblockd work on every busy one.
> 
> In addition, sata_pmp_qc_defer_cmd_switch() reserves ap->excl_link for one
> waiting link, and __ata_qc_complete() only clears it when that link
> completes.  Waking all other busy links sends the ineligible kblockd
> workers straight into ap->lock contention, command translation, and
> another ATA_DEFER_PORT rejection, which re-sets ATA_PFLAG_PORT_DEFERRED
> and repeats the broadcast on the next switch.  Checking ap->excl_link
> first, or tracking deferred links in a bitmask, would avoid waking idle
> and ineligible links.
> 
>>   static void ata_scsi_schedule_deferred_qc(struct ata_link *link)
>>   {
>>   	struct ata_queued_cmd *qc = link->deferred_qc;
>> @@ -1838,6 +1869,8 @@ static void ata_scsi_schedule_deferred_qc(struct ata_link *link)
>>   
>>   	lockdep_assert_held(ap->lock);
>>   
>> +	ata_scsi_run_deferred_links(link);
>> +
>>   	/*
>>   	 * If we have a deferred qc, then qc_defer() is defined and we can use
>>   	 * this callback to determine if this qc is good to go, unless EH has
> 
> [Severity: Medium]
> Should ata_scsi_run_deferred_links() be skipped when
> ata_port_eh_scheduled(ap) is true?
> 
> It is called before the ata_port_eh_scheduled(ap) check below.  When EH is
> pending or in progress (for example via ata_eh_finish() ->
> __ata_eh_qc_complete() -> ata_scsi_qc_complete()), ap->nr_active_links
> drops to zero and ata_scsi_run_deferred_links() clears
> ATA_PFLAG_PORT_DEFERRED and kicks all sibling PMP queues, causing spurious
> dispatches and requeue churn while EH is active.
> 
> More broadly, reaching directly into sibling sdev->request_queue pointers
> and calling blk_mq_run_hw_queues() under ap->lock bypasses SCSI midlayer
> coordination (shost->host_lock, blk_get_queue(), and SDEV_DEL or
> SHOST_RECOVERY checks as in scsi_starved_list_run()).  Exposing a SCSI
> midlayer helper to restart deferred sibling queues would avoid breaking
> that layering.
> 

