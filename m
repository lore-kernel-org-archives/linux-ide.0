Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.195.37.255
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797770933;
	b=C0Hqw1jaekQEs8sI4O49BSCi6ET8vjb8DccAWb7bBzWP4hgA2vhJsmNYxOn9eriz1yjl
	 rvajJ14Qm/wBoLkILmVlAGf48stLvsBSjGpeZR1gYp3spfXup5ikEV0S5JReywcWO0e+a
	 U7wEqvbx1SMSyhpA0kwkJ1kzH/lO5UQhZlJL8aeMJh3kTN+8umGicW8wdvCGB2g4ADm+0
	 v5y3iGgcsSOKohFxghAZ/wryHAtnmMFx1NBd9NBFKtz9wBZ7VVKmpePk13nbFHPz6pWpX
	 bhBMCRo+qjVARefjGarh3UXKji4A52FhgDZLBywWf/c9Uvhe9YhWj8Fl7hbtHCGpdew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770933;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GHTK5dK5JM9lnYQtCdLgPfQyGudGMUfSwRmyR3Z+03g=;
	b=rPPDagNMpp1Y4WmAQAxR7lKMiBA2j6VCBmTv3ORbIMsi7zhxMqK4dq0/0t6/wwjqZqZ+
	 y/ELketT1aVf9b+IMnkH/Nu/1HIPdt2C2CSZqS3TZpHanBN5LcB3qx7GCVgn70Uo7u8jS
	 6lspeA+fL4BN7DST2bL8OyfWF1dYI1l5EhalUlnSoUt+HYJdjTcY4B6/nvxcZqAEUh5t4
	 U0wCw4rsueEf2QaStLg1TsAcCcND3DXaTHR7mXAo0dbVAL1CvozsR4yZVcyavPUu/k6qo
	 HBk2lCeGg9vU92yZW6elxnfk7e6b2kvWNqyon4kX4x3Oa2irPysCiH/QlMp7cyNaJBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dreschner.net;
	spf=pass smtp.mailfrom=dreschner.net;
	dkim=pass header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=Y2a5968K;
	arc=none smtp.remote-ip=159.195.37.255
Received: from server-g12.dreschner.net (server-g12.dreschner.net [159.195.37.255])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A28606A31A;
	Sun, 20 Dec 2026 12:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dreschner.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dreschner.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=Y2a5968K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dreschner.net;
	s=202602; t=1797770924;
	bh=j1xLlf9OW3BiR5vPm2R3PQA4sswmF2bCSAd3t+61Jio=;
	h=From:To:Cc:Subject:Date:From;
	b=Y2a5968K8h+TEwjbD/E0HaW9Bf7vos4A8K8JCjw0NWrPmP4RXWhxuED8T7QeChBSF
	 8huAlOqO/jdWn9xye099MV5Qh2uc/86jubOMk4vYHzWRLaPFlOeECdc64OFNhCU53E
	 hJM6bKvTr5grJR5wUZzc+19A3iNtXJDQuTkjJVhvQZnM8uNtGrbyfZQISLy5jm3UBQ
	 Uq8GkV5/3+STZ6hR8s2W0bgUBn/GzACvk0ppM2zulRC7GnApf0A89+UkmshS2YuWjw
	 JiuHwaeJfdest6Rx5RfC93xL/y/mkr6w/MhJTMejBk2nZK6EJmX8j5kGETcJEktGuf
	 +mvMS/m0DDHbYae/GSWkg+S7lGG43wKJi7WcNC2PKN6cyHzv3hQ0xYsXu4JOQgMC6q
	 Dzw3hsY+AxuuZinNJRYSg9iWeLRAhRUQHZZaFKvhG/5E6zHgZXqUO5qyEAUZ9WikR0
	 RMLCIixNBnsCT5Pe7IIipmNOkaLn1m+wlNqHZd2auRk8WER4XQMS7YXLVSqjBhhI4/
	 itNhhfnPuIK1DU/L1xeWqC7I8vjhfNFFIQGGjhaTc2KWL7qFWPZXu++eT1GgL420LH
	 utJELvjVO6dbugai0Zl49E5OjFJ5TJJV9ybNybFV8IBZMqBJ3cfmUPFbtQ9A9IuUC1
	 /0nIF1OVfMWohDrqDwGPT11o=
Received: from tuxedo.lan.heidelberg.dreschner.net (p5dc2d0f4.dip0.t-ipconnect.de [93.194.208.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by server-g12.dreschner.net (Postfix) with ESMTPSA id 50E2E5F7F2;
	Sun, 20 Dec 2026 13:48:44 +0100 (CET)
From: David Dreschner <kernel-2026@dreschner.net>
To: dlemoal@kernel.org,
	cassel@kernel.org
Cc: linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Dreschner <kernel-2026@dreschner.net>
Subject: [RFC PATCH] ata: libata-scsi: avoid stalls when switching between PMP links
Date: Sun, 20 Dec 2026 13:48:31 +0100
Message-ID: <20261220124831.736359-1-kernel-2026@dreschner.net>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Behind a port multiplier with command-based switching, only one device can
have active commands. libata refuses commands for the other devices with
SCSI_MLQUEUE_HOST_BUSY. If several devices are busy, the port is then often
idle although commands are waiting:

 - When the port becomes idle, nothing reruns the queue of a refused
   device. The SCSI layer does not put it on its starved list in this
   case, so the command waits for the blk-mq retry, which takes 4 to 8 ms
   with HZ=250.
 - host_blocked applies to the whole port, so it also stops the device
   that is using it.

Rerun the queues of the other links when the port becomes idle, and return
SCSI_MLQUEUE_DEVICE_BUSY to block only the refused device. Both changes are
needed: each one alone was slower than the current code in one test.

4 KiB random reads per second on two SATA SSDs behind an ASM1092R:

                     before           after
  both, QD1     7383 + 7364     7437 + 7440
  both, QD8     8861 + 8836   20675 + 21126

With a backport to 6.12, 500 synced writes to btrfs on a RAID1 of these
SSDs take about 1 s instead of 4.5 s.

Claude Code (claude-opus-5-5) found the cause and wrote the patch, the
tests and this changelog.

Signed-off-by: David Dreschner <kernel-2026@dreschner.net>
---

Notes:
    RFC because I would like to know whether you agree with the approach.
    
    Tested:
     - On the SSDs above: 7.4.0-rc2 read-only, and a backport to 6.12.122 that
       my server now runs with.
     - In a VM with a simulated port multiplier: link errors, hot unplug, lost
       commands and a hanging device. Also AHCI without a port multiplier.
    
    Not tested: sata_sil24, sata_mv and the PATA drivers that return
    ATA_DEFER_PORT. The new return value applies to them as well.
    
    Known limit: with three or more busy devices, one can miss its turn
    several times.
    
    I also tried to keep the refused commands in libata, in the direction of
    commit f233124fb36c ("ata: libata-scsi: do not use the deferred QC feature
    on PMPs with CBS"). Their block layer timeouts keep running, so one hanging
    device caused I/O errors on the healthy one.
    
    I reported the slow writes and ran the tests on my server. Claude Code did
    the rest, including the VM tests.

 drivers/ata/libata-scsi.c | 46 ++++++++++++++++++++++++++++++++++++---
 include/linux/libata.h    |  1 +
 2 files changed, 44 insertions(+), 3 deletions(-)

diff --git a/drivers/ata/libata-scsi.c b/drivers/ata/libata-scsi.c
index cd3d9731d..e14ebf6a3 100644
--- a/drivers/ata/libata-scsi.c
+++ b/drivers/ata/libata-scsi.c
@@ -1831,6 +1831,37 @@ enum scsi_timeout_action ata_scsi_requeue_deferred_qc(struct ata_port *ap,
 	return action;
 }
 
+/*
+ * Run the queues of all PMP links other than @link, which just completed a
+ * command, if the port is idle and a command was refused with ATA_DEFER_PORT.
+ * Nothing else reruns them when a command completes on @link, so the refused
+ * command would have to wait until blk-mq retries it after
+ * BLK_MQ_RESOURCE_DELAY.
+ *
+ * Start with the link after @link. If no link has reserved the port through
+ * excl_link, the first queue usually gets it, so a fixed order could starve the
+ * last links.
+ */
+static void ata_scsi_run_deferred_links(struct ata_link *link)
+{
+	struct ata_port *ap = link->ap;
+	struct scsi_device *sdev;
+	int i, pmp;
+
+	if (likely(!(ap->pflags & ATA_PFLAG_PORT_DEFERRED)) ||
+	    ap->nr_active_links)
+		return;
+
+	ap->pflags &= ~ATA_PFLAG_PORT_DEFERRED;
+
+	for (i = 1; i < ap->nr_pmp_links; i++) {
+		pmp = (link->pmp + i) % ap->nr_pmp_links;
+		sdev = ap->pmp_link[pmp].device[0].sdev;
+		if (sdev)
+			blk_mq_run_hw_queues(sdev->request_queue, true);
+	}
+}
+
 static void ata_scsi_schedule_deferred_qc(struct ata_link *link)
 {
 	struct ata_queued_cmd *qc = link->deferred_qc;
@@ -1838,6 +1869,8 @@ static void ata_scsi_schedule_deferred_qc(struct ata_link *link)
 
 	lockdep_assert_held(ap->lock);
 
+	ata_scsi_run_deferred_links(link);
+
 	/*
 	 * If we have a deferred qc, then qc_defer() is defined and we can use
 	 * this callback to determine if this qc is good to go, unless EH has
@@ -1958,7 +1991,14 @@ static int ata_scsi_qc_issue(struct ata_port *ap, struct ata_queued_cmd *qc)
 		ret = SCSI_MLQUEUE_DEVICE_BUSY;
 		goto free_qc;
 	case ATA_DEFER_PORT:
-		ret = SCSI_MLQUEUE_HOST_BUSY;
+		/*
+		 * Do not return SCSI_MLQUEUE_HOST_BUSY: until all active
+		 * commands have completed in the SCSI layer, it would also
+		 * block the link that is using the port and the queues run by
+		 * ata_scsi_run_deferred_links().
+		 */
+		ap->pflags |= ATA_PFLAG_PORT_DEFERRED;
+		ret = SCSI_MLQUEUE_DEVICE_BUSY;
 		goto free_qc;
 	default:
 		WARN_ON_ONCE(1);
@@ -2014,8 +2054,8 @@ static int ata_scsi_qc_issue(struct ata_port *ap, struct ata_queued_cmd *qc)
  *	spin_lock_irqsave(host lock)
  *
  *	RETURNS:
- *	0 on success, SCSI_ML_QUEUE_DEVICE_BUSY or SCSI_MLQUEUE_HOST_BUSY if the
- *	command needs to be deferred.
+ *	0 on success, SCSI_MLQUEUE_DEVICE_BUSY if the command needs to be
+ *	deferred.
  */
 static int ata_scsi_translate(struct ata_device *dev, struct scsi_cmnd *cmd,
 			      ata_xlat_func_t xlat_func, struct ata_port *ap)
diff --git a/include/linux/libata.h b/include/linux/libata.h
index f2fd0899c..78ff0aff3 100644
--- a/include/linux/libata.h
+++ b/include/linux/libata.h
@@ -276,6 +276,7 @@ enum {
 	ATA_PFLAG_PIO32		= (1 << 20),  /* 32bit PIO */
 	ATA_PFLAG_PIO32CHANGE	= (1 << 21),  /* 32bit PIO can be turned on/off */
 	ATA_PFLAG_EXTERNAL	= (1 << 22),  /* eSATA/external port */
+	ATA_PFLAG_PORT_DEFERRED	= (1 << 23),  /* cmd refused, port was busy */
 
 	/* struct ata_queued_cmd flags */
 	ATA_QCFLAG_ACTIVE	= (1 << 0), /* cmd not yet ack'd to scsi lyer */

base-commit: 83264369f1ff6e6ae52d2fe3e9dda6d34a003b5d
-- 
2.56.1

